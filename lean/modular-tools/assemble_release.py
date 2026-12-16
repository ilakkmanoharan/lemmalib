#!/usr/bin/env python3
"""Assemble the public Collatz and Beal component catalogue from Codespaces receipts."""

import argparse
from collections import Counter
from graphlib import TopologicalSorter
import hashlib
import json
from pathlib import Path
import shutil
import subprocess

PACKAGES = (
    "collatz-analytic", "collatz-fractal59", "collatz-synchronized-quota",
    "collatz-finite-parity", "ternary-mixed-blocks",
)
BASELINE = "4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a"
SIGNAL = "LEAN_AUDIT\t"


def load(path):
    return json.loads(path.read_text())


def insert_after(path, marker, text):
    original = path.read_text()
    if text.strip() in original:
        return
    prefix, separator, suffix = original.partition(marker)
    if not separator:
        raise ValueError(f"Missing navigation anchor in {path}")
    path.write_text(prefix + separator + text + suffix)


def assemble(repo, audits, beal, archived):
    lean = repo / "lean"
    research = repo / "reasoningtraces/modular"
    tools = research / "tools"
    evidence = lean / "modular-evidence"
    evidence.mkdir(exist_ok=True)
    counts = list(PACKAGES)
    maps = [tools / "collatz-components.json", lean / "beal-components/component-map.json"]
    if archived:
        counts.append("collatz-archive-components")
        maps.append(lean / "collatz-archive-components/components.json")
    arguments = []
    for package in counts:
        dest = evidence / f"{package}.jsonl"
        shutil.copyfile(audits / dest.name, dest)
        arguments.extend(["--axioms", f"{package}={dest}"])
    beal_report = load(beal)
    beal_path = evidence / "beal-components.jsonl"
    compared = set(beal_report.get("baseline_signature_comparison", []))
    beal_rows = [
        {"name": name, "axioms": axioms, **({"baseline_declaration": name} if name in compared else {})}
        for name, axioms in beal_report["declarations"].items()
    ]
    beal_path.write_text("".join(SIGNAL + json.dumps(row, ensure_ascii=False) + "\n" for row in beal_rows))
    shutil.copyfile(beal, evidence / "beal-replay.json")
    arguments.extend(["--axioms", f"beal-components={beal_path}"])

    subprocess.run([
        "python3", str(tools / "build_catalogue.py"), "--repo", str(repo),
        "--output", str(research), "--require-audits", *arguments, *map(str, maps),
    ], check=True)

    catalogue = load(research / "catalogue.json")
    relations = load(research / "dependencies.json")
    rows = catalogue["modules"]
    paths = {row["path"] for row in rows}
    assert len(paths) == catalogue["module_count"]
    for row in rows:
        assert hashlib.sha256((repo / row["path"]).read_bytes()).hexdigest() == row["sha256"]
        for decl in row["declarations"]:
            assert "sorryAx" not in decl["check"]["axioms"], decl
            assert decl["papers"] and decl["pull_requests"], (row["module"], decl["name"])
    graph = {row["id"]: [] for row in rows}
    for edge in relations["edges"]:
        graph[edge["to"]].append(edge["from"])
    assert len(tuple(TopologicalSorter(graph).static_order())) == len(rows)

    modules = Counter(row["package"] for row in rows)
    declarations = Counter()
    for row in rows:
        declarations[row["package"]] += len(row["declarations"])
    collatz_count = len(rows) - modules["beal-components"]
    docs = [
        "# Modular Lean verification", "",
        "**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA · "
        "[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)", "",
        f"GitHub Codespaces replayed {len(rows)} declaration-bearing source modules "
        f"and recorded {catalogue['declaration_count']} named declaration checks on December 16, 2026. "
        f"There are {collatz_count} Collatz modules and {modules['beal-components']} Beal modules. "
        "The counts cover files that declare a definition, proposition, theorem, or supporting result. "
        "Existing import paths still provide compatibility entry points.", "",
        "| Package | Source modules | Named checks | Evidence |",
        "| --- | ---: | ---: | --- |",
    ]
    for package in (*counts, "beal-components"):
        docs.append(
            f"| [{package}]({package}/) | {modules[package]} | {declarations[package]} | "
            f"[Codespaces declaration report](modular-evidence/{package}.jsonl) |"
        )
    docs.extend([
        "", "The Collatz comparison runs the original and modular Lean sources in separate environments. "
        "It compares alpha-normalized kernel types, available transparent definition bodies, and per-declaration kernel axiom sets. "
        "The earlier names of formerly private helpers are mapped to the names of their reusable components. "
        "The Fractal59 certificates retain the recorded native-evaluation axioms. Every reported axiom is listed in the declaration reports.",
        "", "The Beal replay checks the exact proposition from pinned Formal Conjectures and the authored local arithmetic, conditional assembly, and registered reduction components. "
        f"All {declarations['beal-components']} components compiled at trust level zero. "
        f"The [Beal replay report](modular-evidence/beal-replay.json) records {len(compared)} baseline comparisons and the kernel axiom sets.",
        "", "[Component catalogue](../reasoningtraces/modular/) · "
        "[Import and observed declaration dependency graph](../reasoningtraces/modular/dependencies.json) · "
        f"[Original release source](https://github.com/ilakkmanoharan/lemmalib/tree/{BASELINE})",
        "", "The catalogue carries the author’s individual paper and PR citations, including citations to related work where a source filing has broader scope. "
        "Open hypotheses are Lean proposition definitions and their proof obligations are shown separately.", "",
    ])
    (lean / "modular-verification.md").write_text("\n".join(docs))
    readme = repo / "README.md"
    field = "| [Reasoning traces](reasoningtraces/) | Authored proof outlines, dependency graphs, and open obligations |"
    insert_after(
        readme, field,
        "\n| [Modular Collatz and Beal](reasoningtraces/modular/) | "
        f"{len(rows)} reusable Lean modules with paper and PR provenance and verified declaration reports |",
    )
    insert_after(
        lean / "README.md", "## Replay in GitHub Codespaces",
        "\n\nFor Collatz and Beal, browse the [modular catalogue](../reasoningtraces/modular/) "
        "and [the Codespaces replay record](modular-verification.md).\n",
    )
    for topic in ("collatz", "beal"):
        path = repo / f"reasoningtraces/{topic}/README.md"
        title = path.read_text().splitlines()[0]
        insert_after(path, title, "\n\n[Modular source, papers, PRs, and dependencies](../modular/)")
    history = lean / "release-verification.md"
    history.write_text(history.read_text().replace(
        "[module inventory](modules.json)",
        f"[original module inventory](https://github.com/ilakkmanoharan/lemmalib/blob/{BASELINE}/lean/modules.json)",
    ))
    subprocess.run(["python3", str(lean / "modular-tools/refresh_inventory.py"), str(repo)], check=True)
    subprocess.run(["python3", str(lean / "inventory.py")], cwd=repo, check=True)
    print(f"VERIFIED {len(rows)} component modules; {len(graph)} acyclic graph nodes; {catalogue['declaration_count']} declaration reports.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo", required=True, type=Path)
    parser.add_argument("--audits", required=True, type=Path)
    parser.add_argument("--beal", required=True, type=Path)
    parser.add_argument("--include-archive", action="store_true")
    args = parser.parse_args()
    assemble(args.repo.resolve(), args.audits.resolve(), args.beal.resolve(), args.include_archive)


if __name__ == "__main__":
    main()
