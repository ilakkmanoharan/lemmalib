#!/usr/bin/env python3
"""Compare extracted Collatz archive declarations with the pinned source replays."""

import argparse
import hashlib
import json
from collections import defaultdict
from pathlib import Path
from tempfile import TemporaryDirectory

from verify_collatz import FORMAT, REV33, audit, axiom_equivalence, result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("repo", type=Path)
    parser.add_argument("baseline_logs", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    package = args.repo / "lean/collatz-archive-components"
    template = Path(__file__).with_name("Audit.lean").read_text()
    component_rows = json.loads((package / "components.json").read_text())["modules"]
    by_family = defaultdict(list)
    for row in component_rows:
        by_family[row["family"]].extend(decl["name"] for decl in row["declarations"])
    lean_path = result(["lake", "env", "printenv", "LEAN_PATH"], package).strip()
    report = []
    with TemporaryDirectory(prefix="lemmalib-archive-audit-") as workdir:
        for family, names in by_family.items():
            baseline = {
                row["name"]: row
                for line in (args.baseline_logs / family / "baseline.log").read_text().splitlines()
                if line.startswith(FORMAT) for row in (json.loads(line[len(FORMAT):]),)
            }
            fresh = audit(package, Path(workdir) / family, template,
                          f"import Lean\nimport CollatzArchive.{family}\n", names, REV33, lean_path)
            for name in names:
                original, modular = baseline[name], fresh[name]
                if original["type"] != modular["type"]:
                    raise RuntimeError(f"The archived kernel type changed for {name}")
                if original["value"] != modular["value"]:
                    raise RuntimeError(f"The archived definition changed for {name}")
                if "sorryAx" in modular["axioms"] or not axiom_equivalence(original["axioms"], modular["axioms"]):
                    raise RuntimeError(f"The archived axiom set changed for {name}")
                report.append({
                    "name": name,
                    "baseline_declaration": name,
                    "sha256_type_repr": hashlib.sha256(modular["type"].encode()).hexdigest(),
                    "definition_body_compared": modular["value"] is not None,
                    "axioms": modular["axioms"],
                    "constants": sorted(set(modular["constants"])),
                })
            print(f"MATCH CollatzArchive.{family}: {len(names)} declarations", flush=True)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text("".join(FORMAT + json.dumps(row, ensure_ascii=False) + "\n" for row in report))


if __name__ == "__main__":
    main()
