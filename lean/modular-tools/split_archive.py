#!/usr/bin/env python3
"""Lift one actual Lean command into each module of the Collatz archive package."""

import argparse
import json
import re
from pathlib import Path

PACKAGE = "collatz-archive-components"
ARCHIVE = Path("left-to-solve")
SOURCES = (
    ("OrbitIntersection", "fork/5/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean"),
    ("ResiduePlateaus", "fork/12/research/collatz-residue-plateaus/Plateau.lean"),
    ("RepeatedResidue", "fork/7/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean"),
    ("TernaryPhases", "upstream/251061/research/ternary-phase-gaps/TernaryPhaseGaps.lean"),
    ("TernaryMaps", "upstream/251078/research/ternary-seven-cycle-least-period/CollatzMaps.lean"),
    ("TailDensity", "upstream/251173/research/collatz-repeat-residue/CollatzTailDensity.lean"),
    ("FourBlockRigidity", "upstream/277424/research/collatz-four-block-rigidity/FourBlockRigidity.lean"),
    ("HalvingBlocks", "upstream/278116/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean"),
    ("FrontierDelay", "upstream/288015/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean"),
)
COMMAND = re.compile(
    r"^(?P<attrs>@\[[^\n]+?\]\s*)?(?P<prefix>(?:(?:private|protected|public|noncomputable) )*)"
    r"(?P<kind>theorem|lemma|def|abbrev|structure|inductive) (?P<name>[\w'.]+)"
)
END = re.compile(r"^(?:#print axioms\b|end\b)")
SCOPED = re.compile(r"^(?:set_option .* in|@\[[^\n]+\])$")
IDENTIFIER = re.compile(r"[\w'.]+")
MATHLIB = "0df444a360eaa60ab8c11dca51a86af692955474"
PIN = "leanprover/lean4:v4.33.1"


def json_write(path, data):
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n")


def declarations(source, family, relative, pr):
    lines = source.read_text().splitlines()
    matches = [(i, match) for i, line in enumerate(lines) if (match := COMMAND.match(line))]
    if not matches:
        raise ValueError(f"No top-level declarations in {source}")
    starts = []
    for pos, (index, _) in enumerate(matches):
        lower = matches[pos - 1][0] + 1 if pos else 0
        while index > lower and SCOPED.fullmatch(lines[index - 1]):
            index -= 1
        if index > lower and lines[index - 1].rstrip().endswith("-/"):
            for line_index in range(index - 1, lower - 1, -1):
                if lines[line_index].startswith("/--"):
                    index = line_index
                    break
                if lines[line_index].startswith("/-"):
                    break
        starts.append(index)
    first = starts[0]
    namespace, = re.findall(r"^namespace ([\w'.]+)$", "\n".join(lines[:first]), re.MULTILINE)
    imports = [line.removeprefix("public ") for line in lines[:first] if re.match(r"^(?:public )?import ", line)]
    preamble = [
        line for line in lines[:first]
        if re.match(r"^(?:namespace |open |local |variable |set_option |noncomputable section)", line)
    ]
    rows = []
    component_names = set()
    for pos, ((index, match), start) in enumerate(zip(matches, starts)):
        stop = starts[pos + 1] if pos + 1 < len(starts) else len(lines)
        stop = next((end for end in range(index + 1, stop) if END.match(lines[end])), stop)
        text = lines[start:stop]
        text[index - start] = re.sub(
            r"^(?P<attrs>@\[[^\n]+?\]\s*)?(?:private |public )",
            lambda m: m["attrs"] or "",
            text[index - start],
        )
        short_name = match["name"]
        component_name = "".join(part[:1].upper() + part[1:] for part in re.split(r"[_\.]+", short_name))
        if component_name.casefold() in component_names:
            role = {"theorem": "Proof", "lemma": "Proof", "def": "Definition"}.get(match["kind"], "Auxiliary")
            component_name = role + component_name
        if component_name.casefold() in component_names:
            component_name += str(index + 1)
        component_names.add(component_name.casefold())
        name = f"{namespace}.{short_name}"
        module = f"CollatzArchive.{family}.{component_name}"
        rows.append({
            "package": PACKAGE,
            "problem": "collatz",
            "family": family,
            "module": module,
            "path": f"lean/{PACKAGE}/{module.replace('.', '/')}.lean",
            "source": str(relative),
            "source_url": pr["entry"]["source"],
            "source_revision": pr["head"],
            "start_line": start + 1,
            "end_line": stop,
            "declarations": [{"name": name, "kind": match["kind"], "historically_private": "private " in match["prefix"]}],
            "pr_urls": [pr["url"]] + [link for link in pr["relatedLinks"] if "/pull/" in link],
            "paper_urls": [link for link in pr["relatedLinks"] if link.startswith("https://sci-layer.vercel.app/articles/")],
            "source_imports": imports,
            "preamble": preamble,
            "namespace": namespace,
            "short_name": short_name,
            "body": "\n".join(text).strip(),
        })
    return rows


def read_audit(path):
    return {
        row["name"]: row for line in path.read_text().splitlines()
        if line.startswith("LEAN_AUDIT\t")
        for row in (json.loads(line.split("\t", 1)[1]),)
    }


def generate(repo, staging, baseline_only):
    original = json.loads((repo / ARCHIVE / "manifest.json").read_text())
    source_entries = {
        entry["archivePath"]: {**pr, "entry": entry}
        for pr in original["pullRequests"] for entry in pr["files"] if entry.get("archivePath")
    }
    package = repo / "lean" / PACKAGE
    staging.mkdir(parents=True, exist_ok=True)
    package.mkdir(parents=True, exist_ok=True)
    (package / "lean-toolchain").write_text(PIN + "\n")
    (package / "lakefile.toml").write_text(
        f'''name = "lemmalib-collatz-archive-components"
defaultTargets = ["CollatzArchive"]

[[require]]
name = "mathlib"
git = "https://github.com/leanprover-community/mathlib4"
rev = "{MATHLIB}"

[[lean_lib]]
name = "CollatzArchive"
'''
    )
    manifests = []
    module_names = []
    for family, relative in SOURCES:
        pr = source_entries[f"sources/{relative}"]
        source = repo / ARCHIVE / pr["entry"]["archivePath"]
        rows = declarations(source, family, ARCHIVE / pr["entry"]["archivePath"], pr)
        source_staging = staging / family
        source_staging.mkdir(exist_ok=True)
        audit = source_staging / "baseline.log"
        (source_staging / "names").write_text("".join(row["declarations"][0]["name"] + "\n" for row in rows))
        (source_staging / "Original.lean").write_text(
            (source.read_text().replace("module\n", "module\nimport Lean\n", 1)
             if re.search(r"^module$", source.read_text(), re.MULTILINE)
             else "import Lean\n" + source.read_text())
             + "\n" + (staging / "Audit.lean").read_text()
        )
        if baseline_only:
            continue
        actual = read_audit(audit)
        current = {}
        for row in rows:
            name, = [decl["name"] for decl in row["declarations"]]
            observed = actual[name]
            words = set(IDENTIFIER.findall(row["body"]))
            lexical = words | {piece for word in words for piece in word.split(".")}
            kernel = set(observed["constants"])
            parents = [
                other["module"]
                for fq_name, other in current.items()
                if other["short_name"] in lexical
                or other["short_name"].rsplit(".", 1)[-1] in lexical
                or fq_name in lexical
                or any(ref == fq_name or ref.startswith(f"{fq_name}.") for ref in kernel)
            ]
            paths = row["paper_urls"]
            if not paths:
                row["paper_urls"] = ["https://sci-layer.vercel.app/articles/collatz-research-record"]
                row["paper_scope"] = "Related research overview"
            row["imports"] = parents
            module_path = repo / row["path"]
            module_path.parent.mkdir(parents=True, exist_ok=True)
            module_path.write_text(
                "\n".join(row["source_imports"] + [f"import {parent}" for parent in parents])
                + "\n\n/-!\nIlakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.\n"
                "ORCID 0009-0008-8073-5416.\n\n"
                f"Source: {row['source_url']}#L{row['start_line']}-L{row['end_line']}\n-/\n\n"
                + "\n".join(row["preamble"]) + "\n\n" + row["body"]
                + f"\n\nend {row['namespace']}\n"
            )
            assert row["module"] not in module_names, row["module"]
            module_names.append(row["module"])
            current[name] = row
            manifests.append({k: v for k, v in row.items() if k not in {"body", "short_name", "preamble", "namespace"}})
        family_module = package / "CollatzArchive" / f"{family}.lean"
        family_module.write_text("\n".join(f"import {row['module']}" for row in rows) + "\n")

    if not baseline_only:
        (package / "CollatzArchive.lean").write_text("\n".join(f"import CollatzArchive.{family}" for family, _ in SOURCES) + "\n")
        json_write(package / "components.json", {"modules": manifests})


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("repo", type=Path)
    parser.add_argument("staging", type=Path)
    parser.add_argument("--baseline-only", action="store_true")
    args = parser.parse_args()
    generate(args.repo, args.staging, args.baseline_only)


if __name__ == "__main__":
    main()
