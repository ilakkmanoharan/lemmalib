#!/usr/bin/env python3
"""Replay this package against the exact pinned Formal Conjectures definition."""

import argparse
import json
import os
import re
import shutil
import subprocess
import tempfile
from pathlib import Path

PIN = "9097e2f90e66d2f6244209cb1c07f7120d17ec53"
ROOT_MODULE = "FormalConjectures.Wikipedia.BealConjecture"
ROOT_FILE = Path("FormalConjectures/Wikipedia/BealConjecture.lean")
PACKAGE = Path(__file__).resolve().parent
MATH_IMPORTS = (
    "Mathlib.Algebra.GCDMonoid.Finset",
    "Mathlib.Data.Nat.Prime.Basic",
    "Mathlib.NumberTheory.FLT.Basic",
)
AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
AXIOM_LINE = re.compile(
    r"'([^'\n]+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)"
)


def command(args, cwd, *, env=None):
    result = subprocess.run(args, cwd=cwd, env=env, capture_output=True, text=True)
    if result.returncode:
        raise SystemExit(f"{' '.join(str(arg) for arg in args)} failed:\n{result.stdout}{result.stderr}")
    return result.stdout


def exact_definition(checkout):
    actual = command(["git", "rev-parse", "HEAD"], checkout).strip()
    if actual != PIN:
        raise SystemExit(f"Expected Formal Conjectures {PIN}, found {actual}")
    source = command(["git", "show", f"{PIN}:{ROOT_FILE.as_posix()}"], checkout)
    start = source.index("namespace BealConjecture\n")
    end = source.index("\n/--", start)
    definition = source[start:end].strip()
    if not definition.startswith("namespace BealConjecture\n\ndef bealConjecture : Prop :="):
        raise SystemExit("Expected the original Formal Conjectures proposition")
    return "\n".join(f"import {module}" for module in MATH_IMPORTS) + f"\n\n{definition}\n\nend BealConjecture\n"


def compare_originals(baseline_root, rows, scratch, compile_module, lean, env):
    originals = {
        "lean/beal-local/LocalObstructions.lean": "LocalObstructions",
        "lean/beal-local/SignatureFilters.lean": "SignatureFilters",
        "lean/beal-normalization/BealPieces.lean": "BealPieces",
        "lean/beal-normalization/DiophantineBridges.lean": "DiophantineBridges",
    }
    archived = ("left-to-solve/sources/upstream/291799/reductions/"
                "BealConjecture.beal_conjecture.R1.H2.R2.H1.R1.H2.R1.H1.R1.lean")
    registered_module = "RegisteredOriginal"
    if not (baseline_root / archived).is_file():
        archived = ("work/left-to-solve-research-paper/evidence/upstream/291799/reductions/"
                    "BealConjecture.beal_conjecture.R1.H2.R2.H1.R1.H2.R1.H1.R1.lean")

    declared = []
    for src, module in originals.items():
        file = baseline_root / src
        if not file.is_file():
            raise SystemExit(f"Missing retained source for signature comparison: {file}")
        text = file.read_text()
        path = Path(module + ".lean")
        (scratch / path).write_text(text)
        compile_module(path)
        tags = {m[1]: m[0] for m in re.findall(
            r"^(theorem|def|abbrev) ([A-Za-z0-9_.]+)\b", text, re.M
        )}
        for row in rows:
            declaration = row["declaration"]
            short = declaration.rsplit(".", 1)[-1]
            if row["source"] == src and declaration == row["upstream_declaration"] and short in tags:
                declared.append((declaration, tags[short]))
    registered = baseline_root / archived
    if registered.is_file():
        text = registered.read_text()
        text = re.sub(r"^import [^\n]+", "import BealComponents.Registered.ParentModulo16.H1", text, count=1)
        path = Path(registered_module + ".lean")
        (scratch / path).write_text(text)
        compile_module(path)
        originals[archived] = registered_module
        namespace = next(line.split(" ", 1)[1] for line in text.splitlines() if line.startswith("namespace "))
        declared.extend((f"{namespace}.{item}", "theorem" if item == "main" else "def")
                        for item in ("H1", "H2", "H3", "main"))

    checks = "\n".join(f"#{'check' if form == 'theorem' else 'print'} {declaration}"
                       for declaration, form in declared)
    exports = {}
    for tag, imports in (("Before", originals.values()), ("After", ["BealComponents"])):
        path = Path(f"Check{tag}.lean")
        (scratch / path).write_text("\n".join(f"import {name}" for name in imports)
                                    + "\n\nset_option pp.universes true\n" + checks + "\n")
        exports[tag] = command([lean, "--trust=0", str(path)], scratch, env=env)
    if exports["Before"] != exports["After"]:
        from difflib import unified_diff
        diff = "".join(unified_diff(exports["Before"].splitlines(keepends=True),
                                    exports["After"].splitlines(keepends=True),
                                    fromfile="archived", tofile="modular"))
        raise SystemExit("Lean signature or definition comparison failed:\n" + diff)
    return [declaration for declaration, _ in declared]


def replay(checkout, component_map, destination, baseline_root=None):
    definition = exact_definition(checkout)
    inherited = command(["lake", "env", "printenv", "LEAN_PATH"], checkout).strip()
    lean = command(["lake", "env", "which", "lean"], checkout).strip()
    if not Path(lean).is_file():
        raise SystemExit("Lake could not select a Lean executable")
    rows = json.loads(component_map.read_text())
    with tempfile.TemporaryDirectory(prefix="lemmalib-beal-exact-") as directory:
        scratch = Path(directory)
        env = dict(os.environ, LEAN_PATH=os.pathsep.join([str(scratch), inherited]))

        def compile_module(path):
            command([lean, "--trust=0", "-o", str(path.with_suffix(".olean")), str(path)],
                    scratch, env=env)

        upstream = scratch / ROOT_FILE
        upstream.parent.mkdir(parents=True)
        upstream.write_text(definition)
        compile_module(ROOT_FILE)
        compiled = set()
        for row in rows:
            module_path = Path(row["path"])
            missing = set(row["imports"]) - compiled
            if missing:
                raise SystemExit(f"{row['module']} has unbuilt dependencies {sorted(missing)}")
            target = scratch / module_path
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(PACKAGE / module_path, target)
            compile_module(module_path)
            compiled.add(row["module"])
        shutil.copyfile(PACKAGE / "BealComponents.lean", scratch / "BealComponents.lean")
        compile_module(Path("BealComponents.lean"))

        declarations = [row["declaration"] for row in rows]
        audit = scratch / "Audit.lean"
        audit.write_text("import BealComponents\n\n" + "\n".join(
            f"#print axioms {declaration}" for declaration in declarations
        ) + "\n")
        stdout = command([lean, "--trust=0", str(audit)], scratch, env=env)
        reports = {name: sorted(part.strip() for part in raw.split(",") if part.strip())
                   for name, raw in AXIOM_LINE.findall(stdout)}
        if set(reports) != set(declarations):
            raise SystemExit(f"Incomplete audit: {sorted(set(declarations) - set(reports))}")
        unexpected = {name: sorted(set(used) - AXIOMS)
                      for name, used in reports.items() if set(used) - AXIOMS}
        if unexpected:
            raise SystemExit(f"Unexpected kernel axiom dependencies: {unexpected}")
        compared = (
            compare_originals(baseline_root, rows, scratch, compile_module, lean, env)
            if baseline_root is not None else []
        )
        report = {
            "lean": command([lean, "--version"], scratch, env=env).strip(),
            "formal_conjectures_revision": PIN,
            "formal_conjectures_path": ROOT_FILE.as_posix(),
            "formal_conjectures_check": "exact proposition definition from pinned source",
            "proof_modules": len(rows),
            "declarations": reports,
            "baseline_signature_comparison": compared,
        }
        destination.parent.mkdir(parents=True, exist_ok=True)
        destination.write_text(json.dumps(report, indent=2) + "\n")
        print(f"Checked {len(compiled)} Beal modules and audited {len(reports)} declarations: {destination}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--formal-conjectures", required=True, type=Path)
    parser.add_argument("--component-map", type=Path, default=PACKAGE / "component-map.json")
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--baseline-root", type=Path,
                        help="LemmaLib checkout with the previously checked source files")
    args = parser.parse_args()
    replay(args.formal_conjectures.resolve(), args.component_map.resolve(), args.output.resolve(),
           args.baseline_root.resolve() if args.baseline_root else None)
