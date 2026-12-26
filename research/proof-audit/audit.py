"""Reproducible BSD preflight; never infer a proof verdict from source inspection."""
from __future__ import annotations
import argparse, hashlib, json, pathlib, subprocess, sys

HERE = pathlib.Path(__file__).resolve().parent
MANIFEST = json.loads((HERE / "manifest.json").read_text())
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}

def git(root, *args):
    return subprocess.check_output(["git", "-C", str(root), *args], stderr=subprocess.STDOUT)

def blob_id(data):
    return hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()

def preflight(root):
    root = pathlib.Path(root).resolve()
    pin = git(root, "rev-parse", "HEAD").decode().strip()
    if pin != MANIFEST["commit"]:
        raise ValueError("wrong upstream commit: " + pin)
    # Compare committed bytes and working-tree bytes, not just filenames.
    if git(root, "status", "--porcelain", "--untracked-files=no").strip():
        raise ValueError("tracked checkout is dirty")
    blobs = {}
    for path, expected in MANIFEST["blobs"].items():
        data = (root / path).read_bytes()
        actual = blob_id(data)
        if actual != expected or data != git(root, "show", f"{pin}:{path}"):
            raise ValueError("blob mismatch: " + path)
        blobs[path] = actual
    config = json.loads((root / "lean/ComparatorChallenges/BSD.json").read_text())
    if (config["theorem_names"] != [MANIFEST["theorem"]]
        or config["challenge_module"] != "ComparatorChallenges.BSD"
        or config["solution_module"] != "OAI.NumberTheory.BSD.WeakBSD"
        or set(config["permitted_axioms"]) != ALLOWED):
        raise ValueError("unexpected challenge configuration")
    if (root / "lean/lean-toolchain").read_text().strip() != MANIFEST["toolchain"]:
        raise ValueError("unexpected toolchain")
    return {"schema": 1, "status": "preflight_only", "upstream_commit": pin,
            "theorem": MANIFEST["theorem"], "blobs": blobs,
            "toolchain": MANIFEST["toolchain"], "requested_axiom_allowlist": sorted(ALLOWED),
            "independent_kernel_verified": False, "observed_axioms": None,
            "comparator_nanoda_enabled_upstream": config.get("enable_nanoda"),
            "limitations": ["No replay or independent statement equivalence established.",
                            "The rank-only theorem is not the full leading coefficient formula."]}

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("checkout", type=pathlib.Path)
    p.add_argument("--out", type=pathlib.Path, required=True)
    args = p.parse_args()
    try:
        report = preflight(args.checkout)
    except (OSError, ValueError, KeyError, subprocess.CalledProcessError) as exc:
        print("preflight failed:", exc, file=sys.stderr)
        return 1
    args.out.write_text(json.dumps(report, indent=2) + "\n")
    print("Preflight passed; kernel verification NOT performed.")
    return 0

if __name__ == "__main__":
    sys.exit(main())
