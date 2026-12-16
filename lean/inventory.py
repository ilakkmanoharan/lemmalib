#!/usr/bin/env python3
"""List Lean modules and import dependencies for the pinned source packages."""

import hashlib
import json
import re
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parent
IMPORT = re.compile(r"^\s*(?:(?:public|private|meta)\s+)*import\s+([^\s/]+)", re.MULTILINE)
EXCLUDED = {".git", ".lake", "node_modules", "__pycache__"}


def is_source(path):
    return not EXCLUDED.intersection(path.parts)


def inventory_package(package, recorded_modules):
    toolchain = (package / "lean-toolchain").read_text().strip()
    modules = {name: package / entry["file"] for name, entry in sorted(recorded_modules.items())}
    rows = []
    for module, path in modules.items():
        source = path.read_bytes()
        imports = sorted(set(IMPORT.findall(source.decode("utf-8"))))
        rows.append({
            "module": module,
            "path": path.relative_to(ROOT).as_posix(),
            "sha256": hashlib.sha256(source).hexdigest(),
            "local_imports": [item for item in imports if item in modules],
            "external_imports": [item for item in imports if item not in modules],
        })
    return {
        "package": package.name,
        "toolchain": toolchain,
        "modules": rows,
        "evidence_files": sorted(
            path.relative_to(ROOT).as_posix()
            for path in package.rglob("*")
            if path.is_file() and is_source(path.relative_to(package))
            and ("axiom" in path.name.lower() or "declarations" in path.name.lower())
        ),
    }


def main():
    provenance = json.loads((ROOT / "package-inventory.json").read_text())
    result = [
        inventory_package(ROOT / record["package"], record["modules"])
        for record in sorted(provenance, key=lambda record: record["package"])
    ]
    rendered = json.dumps(result, indent=2) + "\n"
    target = ROOT / "modules.json"
    if sys.argv[1:] == ["--check"]:
        if target.read_text() != rendered:
            raise SystemExit("Lean inventory differs from the package sources.")
    elif not sys.argv[1:]:
        target.write_text(rendered)
    else:
        raise SystemExit("usage: python3 lean/inventory.py [--check]")
    print(f"{sum(len(package['modules']) for package in result)} Lean files across {len(result)} packages")


if __name__ == "__main__":
    main()
