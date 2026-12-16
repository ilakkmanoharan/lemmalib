import re
import subprocess
import tempfile
from pathlib import Path

pattern = re.compile(r"'([^'\n]+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)")


def dependencies(content):
    reports = {}
    for name, raw in pattern.findall(content):
        reports[name] = frozenset(axiom.strip() for axiom in raw.split(",") if axiom.strip())
    return reports


root = Path(__file__).resolve().parent
modules = [
    ("collatz-finite-parity", "Papers.manoharan_finite_parity_words_collatz.ParityWord"),
    ("ternary-mixed-blocks", "Papers.manoharan_ternary_mixed_block_descent.MixedBlocks"),
]
for package, module in modules:
    directory = root / package
    expected = dependencies((directory / "AXIOMS.txt").read_text())
    if not expected:
        raise ValueError(f"No historical reports in {package}")
    with tempfile.TemporaryDirectory() as scratch:
        check = Path(scratch) / "Replay.lean"
        check.write_text(f"import {module}\n" + "".join(f"#print axioms {name}\n" for name in expected))
        run = subprocess.run(["lake", "env", "lean", "--trust=0", str(check)], cwd=directory,
                             capture_output=True, text=True)
        if run.returncode:
            raise SystemExit(run.stdout + run.stderr)
        output = run.stdout
    actual = dependencies(output)
    if actual != expected:
        differences = sorted(name for name in expected.keys() | actual.keys() if expected.get(name) != actual.get(name))
        raise SystemExit(f"{package}: changed axiom sets: {differences}")
    allowed = {"propext", "Classical.choice", "Quot.sound"}
    if any(axioms - allowed for axioms in actual.values()):
        raise SystemExit(f"{package}: unexpected axioms")
    print(f"{package}: {len(actual)} named declarations match the archived kernel reports")
