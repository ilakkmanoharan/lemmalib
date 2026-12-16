#!/usr/bin/env python3
"""Compare the original and modular Collatz declarations in independent Lean environments."""

import argparse
from collections import defaultdict
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile

BASELINE = "4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a"
REV36 = "leanprover/lean4:v4.36.0"
REV33 = "leanprover/lean4:v4.33.1"
FORMAT = "LEAN_AUDIT\t"


def result(args, cwd, env=None):
    run = subprocess.run(args, cwd=cwd, env=env, text=True, capture_output=True)
    if run.returncode:
        raise RuntimeError(f"{' '.join(str(arg) for arg in args)}\n{run.stdout}{run.stderr}")
    return run.stdout


def original_name(name):
    return name.replace(".Internal.", ".").replace("Fractal59.Rule.literal", "Fractal59.literal")


def axiom_equivalence(old, new):
    def canonical(name):
        name = re.sub(r"_private\..*?\.\d+\.", "", name)
        declaration, native, tag = name.partition("._native.native_decide.")
        if native:
            return declaration.rsplit(".", 1)[-1] + native + tag
        return name

    return sorted(map(canonical, old)) == sorted(map(canonical, new))


def after_import(source):
    if re.match(r"(?:/\*.+?\*/\s*)?module\b", source, flags=re.DOTALL):
        return re.sub(r"(^module[^\n]*\n)", r"\1import Lean\n", source, count=1, flags=re.MULTILINE)
    # Top-level modern headers in this corpus use plain source files or module on its own line.
    if re.search(r"^module\s*$", source, re.MULTILINE):
        return re.sub(r"(^module[^\n]*\n)", r"\1import Lean\n", source, count=1, flags=re.MULTILINE)
    return "import Lean\n" + source


def audit(root, stage, audit_text, imports_or_source, names, toolchain, lean_path):
    stage.mkdir(parents=True, exist_ok=True)
    script = stage / "Inspect.lean"
    script.write_text(imports_or_source + "\n\n" + audit_text)
    names_path = stage / "names"
    names_path.write_text("\n".join(names) + "\n")
    env = dict(os.environ, LEAN_PATH=lean_path, LEMMALIB_AUDIT_NAMES=str(names_path))
    output = result(["lean", f"+{toolchain}", "-j1", "--trust=0", str(script)], root, env)
    return {
        record["name"]: record for line in output.splitlines()
        if line.startswith(FORMAT) for record in (json.loads(line[len(FORMAT):]),)
    }


def verify(args):
    repo = args.repo.resolve()
    audit_text = args.audit.read_text()
    data = json.loads(args.mapping.read_text())
    groups = defaultdict(list)
    for module in data:
        groups[(module["package"], module["source_path"])].extend(module["declarations"])

    report = defaultdict(list)
    for (package, source), declarations in groups.items():
        if args.packages and Path(package).name not in args.packages:
            continue
        package_root = repo / package
        toolchain = (package_root / "lean-toolchain").read_text().strip()
        if toolchain not in {REV33, REV36}:
            raise RuntimeError(f"Unexpected toolchain {toolchain}")
        if toolchain == REV36:
            inherited = args.dependency_path.read_text().strip()
            built = args.build36 / Path(package).name
        else:
            inherited = ""
            built = package_root / ".lake/build/lib/lean"
        lean_path = os.pathsep.join(item for item in (str(built), inherited) if item)
        module_name = ".".join(Path(source).relative_to(package).with_suffix("").parts)
        old_source = result(["git", "show", f"{BASELINE}:{source}"], repo)
        old_names = [original_name(declaration["name"]) for declaration in declarations]
        new_names = [declaration["name"] for declaration in declarations]

        with tempfile.TemporaryDirectory(prefix="lemmaLib-declarations-") as tmp:
            staging = Path(tmp)
            original = audit(
                repo, staging / "original", audit_text, after_import(old_source),
                old_names, toolchain, inherited,
            )
            current = audit(
                repo, staging / "current", audit_text, f"import Lean\nimport {module_name}\n",
                new_names, toolchain, lean_path,
            )

        for old_name, new_name in zip(old_names, new_names):
            before, after = original[old_name], current[new_name]
            if before["type"] != after["type"]:
                raise RuntimeError(f"Changed kernel type for {new_name}:\n{before['type']}\n{after['type']}")
            old_value, new_value = before["value"], after["value"]
            if old_value is not None and new_value is not None:
                if old_value != new_value:
                    raise RuntimeError(f"Changed definitional body of {new_name}:\n{old_value}\n{new_value}")
            if "sorryAx" in after["axioms"] or not axiom_equivalence(before["axioms"], after["axioms"]):
                raise RuntimeError(f"Changed kernel axioms for {new_name}: {before['axioms']} -> {after['axioms']}")
            report[Path(package).name].append({
                "name": new_name,
                "sha256_type_repr": hashlib.sha256(after["type"].encode()).hexdigest(),
                "definition_body_compared": old_value is not None and new_value is not None,
                "baseline_declaration": old_name,
                "axioms": after["axioms"],
                "constants": sorted(set(after["constants"])),
            })
        print(f"MATCH {module_name}: {len(new_names)} declaration signatures and axiom sets", flush=True)

    args.output.mkdir(parents=True, exist_ok=True)
    for package, rows in report.items():
        target = args.output / f"{package}.jsonl"
        target.write_text("".join(FORMAT + json.dumps(row, ensure_ascii=False) + "\n" for row in rows))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo", required=True, type=Path)
    parser.add_argument("--mapping", required=True, type=Path)
    parser.add_argument("--audit", required=True, type=Path)
    parser.add_argument("--output", required=True, type=Path)
    parser.add_argument("--dependency-path", type=Path, default=Path("/tmp/lemmalib-modular-path436"))
    parser.add_argument("--build36", type=Path, default=Path("/tmp/lemmalib-modular-build436"))
    parser.add_argument("packages", nargs="*")
    verify(parser.parse_args())


if __name__ == "__main__":
    main()
