#!/usr/bin/env python3
"""Refresh the public Lean package inventory from the released source trees."""

import argparse
import json
from pathlib import Path
import re
import subprocess

IMPORT = re.compile(r"^(?:(?:public|meta|private) )*import ([\w'.]+)", re.MULTILINE)
NEW_PACKAGES = {
    "beal-components": {
        "topic": "Beal conjecture",
        "paperAndVenueLinks": [
            "https://sci-layer.vercel.app/articles/beal-normalization-and-branch-interfaces",
            "https://sci-layer.vercel.app/articles/beal-local-residue-certificates",
            "https://sci-layer.vercel.app/articles/beal-mod16-fourth-power-reduction",
        ],
        "relatedResearchLinks": [
            "https://github.com/lefttosolve2/open-math-agents/pull/248456",
            "https://github.com/lefttosolve2/open-math-agents/pull/291799",
        ],
    },
    "collatz-archive-components": {
        "topic": "Collatz and residue-affine dynamics archive",
        "paperAndVenueLinks": ["https://sci-layer.vercel.app/articles/collatz-research-record"],
        "relatedResearchLinks": [],
    },
}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("repo", type=Path)
    args = parser.parse_args()
    lean = args.repo / "lean"
    index = lean / "package-inventory.json"
    rows = json.loads(index.read_text())
    existing = {row["package"]: row for row in rows}
    for name, metadata in NEW_PACKAGES.items():
        if (lean / name / "lean-toolchain").exists() and name not in existing:
            existing[name] = {"package": name, "directory": f"lean/{name}", **metadata}
    visible = subprocess.check_output(
        ["git", "ls-files", "--cached", "--others", "--exclude-standard", "-z", "--", "lean"],
        cwd=args.repo,
    ).decode().split("\0")
    for name, row in existing.items():
        package = lean / name
        row["toolchain"] = (package / "lean-toolchain").read_text().strip()
        previous = row.get("modules", {})
        prefix = f"lean/{name}/"
        files = (args.repo / file for file in sorted(set(visible)) if file.startswith(prefix) and file.endswith(".lean"))
        paths = {
            ".".join(path.relative_to(package).with_suffix("").parts): path
            for path in files if path.is_file()
        }
        row["modules"] = {}
        for module, path in paths.items():
            imports = sorted(set(IMPORT.findall(path.read_text())))
            row["modules"][module] = {
                **previous.get(module, {}),
                "file": path.relative_to(package).as_posix(),
                "imports": imports,
                "localImports": [parent for parent in imports if parent in paths],
            }
    index.write_text(json.dumps(sorted(existing.values(), key=lambda row: row["package"]), ensure_ascii=False, indent=2) + "\n")


if __name__ == "__main__":
    main()
