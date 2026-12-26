#!/usr/bin/env bash
set -euo pipefail
cd "$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
lean --version
lean --version | grep -F 'version 4.33.1'
while read -r sha path; do
  test "$(git hash-object "$path")" = "$sha"
  printf 'SOURCE %s %s\n' "$sha" "$path"
done < SOURCE-BLOBS.tsv
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
export LEAN_PATH="$scratch"
audit="$scratch/axioms.txt"
for module in SatBoundary SatResolutionCache SatResolutionDag SatResolutionSlice SatResolutionParameters SatResolutionPigeonhole SatResolutionCritical SatResolutionRestriction SatNeuralCache SatRenamingCache SatAdaptiveCache SatCacheFrontier SatTseitinCache SatTseitinGirth SatTseitinExpansion SatTseitinFibers; do
  lean --trust=0 --root=research/pnp-resolution-replay -o "$scratch/$module.olean" "research/pnp-resolution-replay/$module.lean" 2>&1 | tee -a "$audit"
done
lean --trust=0 --root=research/pnp-gpu-harness research/pnp-gpu-harness/GpuHarness.lean 2>&1 | tee -a "$audit"
for module in CacheWork ScanCache ScanRename AsymmetricScan RenamedCache CoreReplacement OddTseitinCore TseitinForest TseitinLoss; do
  lean --trust=0 --root=research/pnp-gpu-harness -o "$scratch/$module.olean" -DautoImplicit=false "research/pnp-gpu-harness/$module.lean" 2>&1 | tee -a "$audit"
done
python3 - "$audit" <<'PY'
import pathlib, re, sys
text = pathlib.Path(sys.argv[1]).read_text()
allow = {"propext", "Classical.choice", "Quot.sound"}
expected = set(pathlib.Path("AUDITED-DECLARATIONS.txt").read_text().splitlines())
seen = {}
pattern = r"^'([^'\n]+)' (?:depends on axioms:\s*\[([^\]]*)\]|does not depend on any axioms)[ \t]*$"
for n, axioms in re.findall(pattern, text, re.MULTILINE):
    if n in seen:
        raise SystemExit(f"FAIL duplicate report for {n}")
    seen[n] = {a.strip() for a in axioms.split(",") if a.strip()}
if "sorryAx" in text or re.search(r"declaration uses ['\"]?sorry", text):
    raise SystemExit("FAIL admitted declaration")
missing = expected - seen.keys()
extra = seen.keys() - expected
unexpected = {n: sorted(a - allow) for n, a in seen.items() if a - allow}
if missing or unexpected or extra:
    raise SystemExit(f"FAIL missing reports={sorted(missing)} extra reports={sorted(extra)} unexpected axioms={unexpected}")
print(f"PASS exact archived historical source, Lean checks and allowed-axiom audit: {len(expected)} named declarations")
PY
