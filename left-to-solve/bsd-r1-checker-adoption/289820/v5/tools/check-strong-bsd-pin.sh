#!/usr/bin/env bash
# Audit the exact registered BSD statement types at a Formal Conjectures revision.
set -euo pipefail

if (( $# > 2 )); then
  echo "Usage: bash tools/check-strong-bsd-pin.sh [Formal Conjectures directory] [expected commit]" >&2
  exit 2
fi

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
fc_dir=${1:-"$root/.oma/formal-conjectures"}
expected_commit=${2:-$(python3 -c 'import json, sys; print(json.load(open(sys.argv[1]))["meta"]["upstreamCommit"])' "$root/data/catalog.json")}
actual_commit=$(git -C "$fc_dir" rev-parse HEAD)
if [[ "$actual_commit" != "$expected_commit" ]]; then
  echo "Expected Formal Conjectures $expected_commit, found $actual_commit" >&2
  exit 2
fi
if ! git -C "$fc_dir" diff --quiet HEAD --; then
  echo "The Formal Conjectures checkout has modified tracked files" >&2
  exit 2
fi

audit_dir=$(mktemp -d)
trap 'rm -f "$audit_dir/Statements.lean" "$audit_dir/axioms.txt"; rmdir "$audit_dir"' EXIT
cat > "$audit_dir/Statements.lean" <<'LEAN'
import FormalConjectures.Millennium.BSD

universe u

namespace BSDPinAudit

def ratWeak : Prop := type_of% @WeierstrassCurve.Affine.Rat.weakBSD
def numberFieldWeak : Prop := type_of% @WeierstrassCurve.Affine.NumberField.weakBSD.{u}
def ratStrong : Prop := type_of% @WeierstrassCurve.Affine.Rat.strongBSD
def numberFieldStrong : Prop := type_of% @WeierstrassCurve.Affine.NumberField.strongBSD.{u}

#print axioms ratWeak
#print axioms numberFieldWeak
#print axioms ratStrong
#print axioms numberFieldStrong

end BSDPinAudit
LEAN

printf 'Auditing Formal Conjectures at %s\n' "$actual_commit"
(
  cd "$fc_dir"
  lake env lean "$audit_dir/Statements.lean"
) | tee "$audit_dir/axioms.txt"

python3 - "$audit_dir/axioms.txt" <<'PY'
from pathlib import Path
import re
import sys

output = Path(sys.argv[1]).read_text(encoding="utf-8")
allowed = {"propext", "Classical.choice", "Quot.sound"}
failed = False
for name in ("ratWeak", "numberFieldWeak", "ratStrong", "numberFieldStrong"):
    declaration = f"'BSDPinAudit.{name}'"
    report = re.search(rf"{re.escape(declaration)} depends on axioms:\s*\[([^\]]*)\]", output)
    if report:
        axioms = {axiom.strip() for axiom in report[1].split(",") if axiom.strip()}
        unexpected = axioms - allowed
        if unexpected:
            print(f"{declaration} uses forbidden axioms: {', '.join(sorted(unexpected))}", file=sys.stderr)
            failed = True
    elif f"{declaration} does not depend on any axioms" not in output:
        print(f"Axiom report missing for {declaration}", file=sys.stderr)
        failed = True

sys.exit(int(failed))
PY
