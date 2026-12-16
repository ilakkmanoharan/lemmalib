#!/usr/bin/env python3
"""Extract cited modules from LemmaLib's Collatz proof sources.

Every source declaration moves exactly once, with its statement and proof.
Existing module names remain imports of the extracted source. Model data and
the corresponding open hypothesis share one module whenever they form one
reusable object. The emitted JSON records source ranges and Lean imports.
"""
from __future__ import annotations

import argparse
from collections import defaultdict
from dataclasses import dataclass, field
import hashlib
import json
from pathlib import Path
import re


SOURCES = {
    "lean/collatz-analytic/Formal/HarmonicCriterion.lean": "HarmonicCriterion",
    "lean/collatz-analytic/Formal/OddWindowArithmetic.lean": "OddWindowArithmetic",
    "lean/collatz-analytic/Formal/SurvivorExhaustion.lean": "SurvivorExhaustion",
    "lean/collatz-fractal59/Formal/Fractal59.lean": "Fractal59",
    "lean/collatz-synchronized-quota/Solution.lean": "SynchronizedQuota",
    "lean/collatz-finite-parity/Papers/manoharan_finite_parity_words_collatz/ParityWord.lean": "ParityWord",
    "lean/ternary-mixed-blocks/Papers/manoharan_ternary_mixed_block_descent/MixedBlocks.lean": "MixedBlocks",
}

DECL = re.compile(
    r"^(?:@\[[^\]]+\]\s*)*(?P<mods>(?:(?:private|noncomputable|protected|public|unsafe)\s+)*)"
    r"(?P<kind>theorem|lemma|def|abbrev|structure|inductive|instance|class|example)\b"
    r"(?:\s+(?P<name>[A-Za-z_][\w'₀-₉!?]*(?:\.[A-Za-z_][\w'₀-₉!?]*)*))?"
)
TOKEN = re.compile(r"[A-Za-z_][\w'₀-₉!?]*(?:\.[A-Za-z_][\w'₀-₉!?]*)*")


@dataclass
class Declaration:
    line: int
    start: int
    end: int
    namespace: str
    kind: str
    name: str | None
    private: bool
    body: str = ""
    group: str = ""
    refs: str = ""

    @property
    def qualified(self):
        if self.name is None:
            return None
        name = self.name
        if self.private:
            name = ("Rule." if self.namespace == "Fractal59" and name == "literal" else "Internal.") + name
        return ".".join(part for part in (self.namespace, name) if part)


@dataclass
class Source:
    imports: list[str] = field(default_factory=list)
    options: list[str] = field(default_factory=list)
    external_opens: list[str] = field(default_factory=list)
    in_file_opens: list[str] = field(default_factory=list)
    audit: list[tuple[str, str]] = field(default_factory=list)
    declarations: list[Declaration] = field(default_factory=list)
    modern: bool = False


def masked(source: str):
    """Preserve layout while blanking nested comments and string literals."""
    result = list(source)
    quote = None
    depth = 0
    index = 0
    while index < len(source):
        pair = source[index:index + 2]
        if depth:
            if pair == "/-":
                depth += 1
                result[index:index + 2] = "  "
                index += 2
                continue
            if pair == "-/":
                depth -= 1
                result[index:index + 2] = "  "
                index += 2
                continue
            if source[index] != "\n":
                result[index] = " "
            index += 1
            continue
        if quote:
            if source[index] == "\\" and index + 1 < len(source):
                result[index:index + 2] = "  "
                index += 2
                continue
            if source[index] == quote:
                quote = None
            if source[index] != "\n":
                result[index] = " "
            index += 1
            continue
        if pair == "/-":
            depth = 1
            result[index:index + 2] = "  "
            index += 2
            continue
        if pair == "--":
            while index < len(source) and source[index] != "\n":
                result[index] = " "
                index += 1
            continue
        if source[index] == '"':
            quote = '"'
            result[index] = " "
        index += 1
    return "".join(result)


def parse(text: str):
    lines = text.splitlines(keepends=True)
    visible = masked(text).splitlines(keepends=True)
    parsed = Source()
    namespace_stack: list[str] = []
    initial = None
    current = None
    for index, shown in enumerate(visible):
        if not shown.strip() or shown[0].isspace():
            continue
        raw = lines[index].strip()
        declaration = DECL.match(shown)
        namespace = ".".join(namespace_stack)
        start = index
        while start > 0 and not visible[start - 1].strip():
            start -= 1
        if raw.startswith("set_option ") and raw.endswith(" in"):
            if current is not None:
                current.end = start
                current = None
            if initial is None:
                initial = start
            continue
        if declaration:
            if current is not None:
                current.end = start
            current = Declaration(
                line=index + 1,
                start=initial if initial is not None else start,
                end=index + 1,
                namespace=namespace,
                kind=declaration["kind"],
                name=None if declaration["kind"] in {"instance", "example"} else declaration["name"],
                private="private" in declaration["mods"].split(),
            )
            initial = None
            parsed.declarations.append(current)
            continue
        if current is not None:
            current.end = start
            current = None
        if raw == "module":
            parsed.modern = True
        elif raw.startswith(("import ", "public import ")):
            parsed.imports.append(raw)
        elif raw.startswith("namespace "):
            namespace_stack.append(raw.removeprefix("namespace "))
        elif raw.startswith("end "):
            ending = raw.removeprefix("end ")
            if not namespace_stack or namespace_stack[-1] != ending:
                raise ValueError(f"unexpected namespace closure at {index + 1}: {raw}")
            namespace_stack.pop()
        elif raw.startswith("open "):
            name = raw.removeprefix("open ")
            if name == "CollatzWindowArithmetic":
                parsed.in_file_opens.append(name)
            else:
                parsed.external_opens.append(raw)
        elif raw.startswith("set_option "):
            parsed.options.append(raw)
        elif raw.startswith("#print axioms "):
            parsed.audit.append((namespace, raw.removeprefix("#print axioms ")))
        elif raw not in ("public section", "@[expose] public section"):
            raise ValueError(f"unsupported top-level line at {index + 1}: {raw}")
    if current is not None:
        current.end = len(lines)
    if namespace_stack:
        raise ValueError("unclosed namespaces")
    for item in parsed.declarations:
        item.body = "".join(lines[item.start:item.end]).strip()
        item.refs = masked(item.body)
    return parsed


def slug(name: str):
    return "".join(piece[:1].upper() + piece[1:] for piece in re.split(r"[_.!?]", name) if piece)


def family(stem: str, item: Declaration):
    name = item.name or "instance"
    if stem == "Fractal59":
        if match := re.fullmatch(r"(?:rule|conjecture)(\d\d)", name):
            return f"Models.Rule{match[1]}"
        if match := re.fullmatch(r"rule(\d\d)_certificate", name):
            return f"Certificates.Rule{match[1]}"
        if name in {"catalogue", "catalogue_size"}:
            return "Catalogue.Models"
        if name in {"Rule", "Rule.step", "iterate", "trace"}:
            return "Core.Iteration"
        if name in {"Rule.WellFormed", "Rule.CycleEdges", "Rule.CycleCertificate",
                    "Rule.DistinctFrom", "Rule.UniversalCycleEntry"}:
            return "Core." + slug(name.removeprefix("Rule."))
        if name in {"middleDigits", "deletedCells", "deletedCellsFamilyConjecture"}:
            return "Models.DeletedCells"
        if name in {"binaryWeight", "thueMorse", "thueMorseFamilyConjecture"}:
            return "Models.ThueMorse"
        if name.startswith("vicsekCross_"):
            return "Vicsek." + slug(name.removeprefix("vicsekCross_"))
        if name.startswith("catalogue_"):
            return "Catalogue." + slug(name.removeprefix("catalogue_"))
        return "Core." + slug(name)
    if stem == "OddWindowArithmetic":
        if item.namespace == "CollatzSmallOrbit":
            if name in {"at128", "checked_table", "hits_one_below_500"}:
                return "SmallOrbit.Table"
            return "SmallOrbit." + slug(name)
        if item.namespace == "CollatzWindowArithmetic":
            return "Envelope." + slug(name)
        return "Quota." + slug(name)
    if stem == "SynchronizedQuota":
        for prefix, names in {
            "Inverse": {"exponent", "oddChild", "child", "exponent_valid", "exponent_order",
                        "padding", "odd_child_spec", "child_spec", "child_injective"},
            "Encoding": {"Digit", "seed", "weight", "cost", "seed_valid", "seeds_distinct",
                         "weighted_size", "lower_size"},
            "Bounds": {"shortcut_clock", "six_step_quota", "odd_step_quota",
                       "exact_stopping_time", "stopping_time_bound"},
        }.items():
            if name in names:
                return prefix + "." + slug(name)
        return "Dynamics." + slug(name)
    if stem == "ParityWord" and item.namespace.endswith(".AffineBlock"):
        return "AffineBlock." + slug(name)
    return slug(name)


def transformed(item: Declaration, parsed: Source):
    """Keep external names and give relocated helpers qualified internal names."""
    private = {
        old.name: old.qualified
        for old in parsed.declarations
        if old.private and old.name and old.namespace == item.namespace
    }
    lifted = {
        old.name: old.qualified
        for old in parsed.declarations
        if old.namespace in parsed.in_file_opens and old.namespace != item.namespace and old.name
    }
    mapping = lifted | private
    body = item.body
    # A declaration head is relative to its source namespace. References can
    # use their full names, preserving name resolution at each split boundary.
    decl = re.search(
        r"(?m)^(?:@\[[^\]]+\]\s*)*(?:(?:private|noncomputable|protected|public|unsafe)\s+)*"
        rf"{item.kind}\b" + (rf"\s+{re.escape(item.name)}(?=\s|\(|\{{|:)" if item.name else ""),
        body,
    )
    if not decl:
        raise ValueError(f"missing declaration header {item.namespace}:{item.line}")
    start, end = decl.span()
    head = body[start:end]
    if item.private and item.name:
        head = re.sub(r"\bprivate\s+", "", head, count=1)
        name = item.qualified.removeprefix(item.namespace + ".")
        head = head[:len(head) - len(item.name)] + name
    if parsed.modern and item.kind == "def" and "@[expose]" not in head:
        head = "@[expose] " + head
    before, rest = body[:start], body[end:]
    pieces = []
    previous = 0
    for match in TOKEN.finditer(masked(rest)):
        root, separator, projections = match[0].partition(".")
        if root not in mapping:
            continue
        pieces.append(rest[previous:match.start()])
        pieces.append(mapping[root] + separator + projections)
        previous = match.end()
    pieces.append(rest[previous:])
    return before + head + "".join(pieces)


def ordered_groups(source: Source, stem: str):
    groups = {}
    preceding = None
    for item in source.declarations:
        if item.name is None:
            if not preceding:
                raise ValueError("anonymous declaration must follow its interface")
            item.group = preceding
        else:
            item.group = family(stem, item)
        groups.setdefault(item.group, []).append(item)
        preceding = item.group
    return groups


def import_graph(source: Source, groups: dict[str, list[Declaration]]):
    # Lexical edges are import prerequisites, not a claim about a proof term.
    # Instances and global simp rules also affect later elaboration.
    by_token = defaultdict(list)
    active_context = []
    imports = {}
    for group, entries in groups.items():
        dependencies = set(active_context)
        for item in entries:
            for token in TOKEN.findall(item.refs):
                for key in {token, *token.split(".")}:
                    dependencies.update(by_token[key])
        imports[group] = sorted(dependencies - {group})
        if any(item.kind == "instance" or "@[simp" in item.body for item in entries):
            active_context.append(group)
        for item in entries:
            for name in (item.name, item.qualified):
                if name:
                    by_token[name].append(group)
                    by_token[name.rsplit(".", 1)[-1]].append(group)
    return imports


def contribution_role(item: Declaration):
    if item.private:
        return "supporting proof" if item.kind in {"theorem", "lemma"} else "supporting definition"
    name = item.name or ""
    if name in {"PositiveOddWindow", "CycleExclusion", "deletedCellsFamilyConjecture",
                "thueMorseFamilyConjecture"} or re.fullmatch(r"conjecture[0-9]{2}", name):
        return "open hypothesis"
    if name in {"DescentCertificate", "ForcedCertificate", "InjectiveOrbit",
                "Rule.UniversalCycleEntry"}:
        return "hypothesis interface"
    if name in {"ordinary_hits_one_of_window", "collatz_of_certificate", "forced_iff_no_injective",
                "allHit_iff_finiteExhaustion", "collatz_iff_finiteExhaustion",
                "positive_window_forces_descent", "dyadic_window_forces_below",
                "dyadic_window_hits_one_by", "below_of_envelope"}:
        return "reduction"
    if item.kind in {"theorem", "lemma"}:
        return "proof"
    return "definition"


def extract(repo: Path, relative: str, stem: str):
    path = repo / relative
    text = path.read_text()
    source = parse(text)
    if not source.declarations:
        raise ValueError(f"{relative} has no source declarations. Start from the pinned release input.")
    groups = ordered_groups(source, stem)
    dependencies = import_graph(source, groups)
    package = Path(*Path(relative).parts[:2])
    old_module = ".".join(Path(relative).relative_to(package).with_suffix("").parts)
    new_prefix = old_module
    copyright = re.match(r"\A(/-\s*\nCopyright.*?-/)", text, re.DOTALL)
    header = copyright[1] if copyright else ""
    title = f"Collatz research modules extracted from `{old_module}`."
    rows = []
    changes = {}
    for group, entries in groups.items():
        module = new_prefix + "." + group
        filename = package.joinpath(*module.split(".")).with_suffix(".lean")
        target = repo / filename
        local_imports = [new_prefix + "." + item for item in dependencies[group]]
        imports = [
            ("public import " if source.modern else "import ") + item
            for item in local_imports
        ]
        sections = [
            header,
            *(["module"] if source.modern else []),
            "\n".join(source.imports + imports),
            ("/-!\n# " + group.replace(".", " · ") + "\n\n"
             + title + "\n\nIlakkuvaselvi Manoharan · Independent Researcher, "
             "Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.\n-/"),
            *(["public section"] if source.modern else []),
            "\n".join(source.options + source.external_opens),
        ]
        prev_ns = ""
        for item in entries:
            if item.namespace != prev_ns:
                if prev_ns:
                    sections.append("end " + prev_ns)
                if item.namespace:
                    sections.append("namespace " + item.namespace)
                prev_ns = item.namespace
            sections.append(transformed(item, source))
        if prev_ns:
            sections.append("end " + prev_ns)
        changes[target] = "\n\n".join(section for section in sections if section) + "\n"
        rows.append({
            "package": str(package),
            "module": module,
            "path": str(filename),
            "source_path": relative,
            "source_sha256": hashlib.sha256(text.encode()).hexdigest(),
            "source_lines": [min(item.start + 1 for item in entries), max(item.end for item in entries)],
            "source_ranges": [[item.start + 1, item.end] for item in entries],
            "declarations": [{
                "name": item.qualified,
                "kind": item.kind,
                "role": contribution_role(item),
                "source_line": item.line,
                "scope": "internal helper" if item.private else "published interface",
            } for item in entries if item.qualified],
            "imports": local_imports,
        })
    facade = [
        *([header, ""] if header else []),
        *(["module", ""] if source.modern else []),
        *(("public import " if source.modern else "import ") + new_prefix + "." + group
          for group in groups),
        "",
        f"/-! {title} This module preserves the original import path. -/",
        "",
    ]
    facade.extend("#print axioms " + ".".join(x for x in (namespace, name) if x)
                  for namespace, name in source.audit)
    changes[path] = "\n".join(facade).rstrip() + "\n"
    return changes, rows


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("repo", type=Path, help="LemmaLib checkout")
    parser.add_argument("output", type=Path, help="Module manifest destination")
    parser.add_argument("--package", action="append", help="Limit to one or more package basenames")
    args = parser.parse_args()
    known_packages = {Path(relative).parts[1] for relative in SOURCES}
    if args.package and (unknown := set(args.package) - known_packages):
        parser.error("unknown packages: " + ", ".join(sorted(unknown)))
    output = []
    changes = {}
    for relative, stem in SOURCES.items():
        if args.package and Path(relative).parts[1] not in args.package:
            continue
        source_changes, rows = extract(args.repo, relative, stem)
        changes.update(source_changes)
        output.extend(rows)
    for path, contents in changes.items():
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(contents)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(output, ensure_ascii=False, indent=2) + "\n")
    print(f"Wrote {len(output)} modules containing {sum(len(item['declarations']) for item in output)} named declarations")


if __name__ == "__main__":
    main()
