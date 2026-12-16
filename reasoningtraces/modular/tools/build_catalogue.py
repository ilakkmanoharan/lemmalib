#!/usr/bin/env python3
"""Build the Collatz and Beal modular source and evidence catalogue."""

import argparse
import hashlib
import json
import os
import re
from collections import Counter, defaultdict
from pathlib import Path
from urllib.parse import quote

AUTHOR = {
    "name": "Ilakkuvaselvi Manoharan",
    "affiliation": "Independent Researcher, Naperville, Illinois, USA",
    "orcid": "https://orcid.org/0009-0008-8073-5416",
}
REPO = "https://github.com/ilakkmanoharan/lemmalib"
AXIOM = re.compile(
    r"'([^'\n]+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)"
)
HERE = Path(__file__).resolve().parent


def read_json(path, default=None):
    if default is not None and not path.is_file():
        return default
    return json.loads(path.read_text())


def write_json(path, data):
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n")


def url_key(url):
    return url.rstrip("/").lower()


def anchor(kind, *parts):
    identity = "/".join(parts)
    return kind + "-" + hashlib.sha256(identity.encode()).hexdigest()[:16]


def links(values, scope):
    return [{"url": url, "scope": scope} for url in values if isinstance(url, str)]


def distinct(items, key):
    return list({key(item): item for item in items}.values())


def load_graphs(repo):
    nodes, names, edges, urls = {}, defaultdict(list), defaultdict(list), defaultdict(list)
    for topic in ("collatz", "beal"):
        path = f"reasoningtraces/{topic}/graph.json"
        graph = read_json(repo / path)
        for node in graph["nodes"]:
            qualified = (topic, node["id"])
            nodes[qualified] = {**node, "graph": path}
            if node.get("declaration"):
                names[(topic, node["declaration"])].append(node["id"])
            for url in list_node_urls(node):
                if node.get("kind") in {"research_route", "paper", "reduction", "proof"}:
                    urls[(topic, url_key(url))].append(node["id"])
        for edge in graph["edges"]:
            edges[(topic, edge["source"])].append((edge["target"], edge["relation"]))
            edges[(topic, edge["target"])].append((edge["source"], edge["relation"]))
    return nodes, names, edges, urls


def list_node_urls(node):
    candidates = []
    for key in ("links", "cited_author_prs", "related_publications"):
        for item in node.get(key) or []:
            candidates.append(item.get("url") if isinstance(item, dict) else item)
    if isinstance(node.get("pull_request"), dict):
        candidates.append(node["pull_request"].get("url"))
    candidates.extend(node.get(key) for key in ("url", "source", "lemma_source"))
    return [url for url in candidates if isinstance(url, str) and url.startswith("https://")]


def archive_index(path):
    indexed = defaultdict(list)
    for pr in read_json(path, {}).get("pullRequests", []):
        for file in pr.get("files", []):
            for value in (
                file.get("source"),
                file.get("archivePath"),
                "left-to-solve/" + file.get("archivePath", ""),
            ):
                if value:
                    indexed[value].append((pr, file))
    return indexed


def load_records(repo):
    catalogues = (
        ("reasoningtraces/pull-requests/public.json", "pull_requests"),
        ("reasoningtraces/pull-requests/lemmapilot.json", "records"),
    )
    prs = {}
    for path, key in catalogues:
        for record in read_json(repo / path).get(key, []):
            prs[url_key(record["url"])] = record
    papers, paper_urls = {}, {}
    pub = read_json(repo / "papers/catalogue.json")
    for item in pub["papers"]:
        paper = {"id": item["id"], "title": item["title"], "url": item["scilayer"], "venues": []}
        for publication in item["links"]:
            kind = publication.get("kind")
            if kind in {"alphaxiv", "zenodo", "ccc_catalogue"} and publication.get("relation") != "related":
                paper["venues"].append({
                    "kind": kind,
                    "url": publication["href"],
                    "status": publication.get("current_doi_status", publication.get("status")),
                })
        papers[item["id"]] = paper
        for link in item["links"]:
            if link.get("kind") not in {"pull_request", "reference"} and link.get("relation") != "related":
                paper_urls.setdefault(url_key(link["href"]), paper)
    return prs, papers, paper_urls


def load_audits(repo, specs):
    available = {}
    for spec in specs:
        package, report = spec.split("=", 1)
        path = Path(report).resolve()
        report_link = path.relative_to(repo).as_posix()
        package = package.removeprefix("lean/")
        text = path.read_text()
        rows = [
            json.loads(line.split("LEAN_AUDIT\t", 1)[1])
            for line in text.splitlines()
            if "LEAN_AUDIT\t" in line
        ]
        if not rows:
            rows = [
                {"name": name, "axioms": [axiom.strip() for axiom in axioms.split(",") if axiom.strip()]}
                for name, axioms in AXIOM.findall(text)
            ]
        for record in rows:
            row = {
                "scope": "codespaces_declaration_axiom_report",
                "report": report_link,
                "axioms": sorted(set(record["axioms"])),
                "constants": sorted(set(record.get("constants", []))),
                **{
                    key: record[key] for key in ("baseline_declaration", "sha256_type_repr") if key in record
                },
            }
            key = (package, record["name"])
            name = record["name"]
            if key in available and available[key]["axioms"] != row["axioms"]:
                raise ValueError(f"Conflicting fresh axioms for {package}: {name}")
            available[key] = row
    return available


def original_rows(repo, manifests, default_package):
    for manifest in manifests:
        value = read_json(manifest)
        if isinstance(value, dict):
            value = value["modules"]
        for row in value:
            package = row.get("package") or default_package
            if not package:
                raise ValueError(f"Missing package on {row['module']} from {manifest}")
            package = package.removeprefix("lean/")
            package_root = row.get("package_path", f"lean/{package}")
            path = row["path"]
            if not (repo / path).is_file() and not path.startswith(package_root + "/"):
                path = f"{package_root}/{path}"
            if not (repo / path).is_file():
                raise ValueError(f"Missing modular source {path}")
            topic = row.get("topic", "beal" if "beal" in package.lower() else "collatz")
            origin = row.get("source_path", row.get("source", ""))
            lines = row.get("source_lines", [row.get("start_line"), row.get("end_line")])
            decls = row.get("declarations")
            if decls is None:
                decls = [row] if row.get("declaration") else []
            if not decls:
                continue  # Import entry points belong to the package, not the research count.
            yield {
                "id": f"{package}:{row['module']}",
                "package": package,
                "topic": topic,
                "module": row["module"],
                "path": path,
                "original_source": origin,
                "original_lines": lines,
                "original_ranges": row.get("source_ranges", [lines] if lines[0] else []),
                "imports": list(dict.fromkeys(row.get("imports", []) + row.get("external_imports", []))),
                "decls": decls,
                "papers": row.get("papers", row.get("paper_urls", [])),
                "pull_requests": row.get("pull_requests", row.get("pr_urls", [])),
                "archive_primary": (row.get("pr_urls") or [None])[0],
                "graph_ids": row.get("graph_ids", []),
                "role": row.get("kind"),
                "source_scope": row.get("status"),
                "registered_resolution": row.get("registered_resolution"),
                "source_package": row.get("source_package", package).removeprefix("lean/"),
                "source_hash": row.get("source_sha256"),
                "contributors": row.get("contributors", []),
                "also_used_in": row.get("also_used_in", []),
                "source_url": row.get("source_url"),
                "upstream_declaration": row.get("upstream_declaration"),
            }


def pinned_lines(url, start, end):
    if start and "#" not in url:
        url += f"#L{start}" + (f"-L{end}" if end and end != start else "")
    return url


def original_locator(row, revision):
    source = row["original_source"]
    start, end = row["original_lines"]
    locator = row["source_url"] or (source if source.startswith("https://") else "")
    if locator:
        return pinned_lines(locator, start, end)
    if not source:
        return None
    if source.startswith("lean/beal-components/provenance/"):
        return pinned_lines(source, start, end)
    if source.startswith("sources/"):
        source = "left-to-solve/" + source
    elif source.startswith("beal-research/"):
        return None  # The local candidate is represented by its published project graph node.
    elif not source.startswith(("lean/", "left-to-solve/")):
        source = f"lean/{row['source_package']}/{source}"
    return pinned_lines(f"{REPO}/blob/{revision}/{quote(source)}", start, end)


def original_file_key(row):
    origin = row["original_source"]
    prefix = f"lean/{row['source_package']}/"
    match = re.fullmatch(r"lean/([^/]+)/(.+)", origin)
    return (match[1], match[2]) if match else (row["source_package"], origin.removeprefix(prefix))


def paper_evidence(value, papers, paper_urls, scope):
    if isinstance(value, dict):
        scope = value.get("scope", scope)
        value = value["id"]
    record = paper_urls.get(url_key(value)) if value.startswith("https://") else papers.get(value)
    return {**record, "scope": scope} if record else None


def enrich_pr(item, records):
    url = item["url"]
    record = records.get(url_key(url), {})
    title = record.get("title", "Research pull request")
    return {
        **item,
        "title": title,
        "access": "collaborators" if record.get("access") or record.get("visibility") == "private" else "public",
        "observed_state": record.get("state", record.get("status")),
        "head": record.get("head_sha", record.get("head")),
    }


def proof_role(topic, name, declared, matched, historical):
    if declared in {"open hypothesis", "hypothesis interface", "hypothesis"}:
        return "hypothesis"
    if declared in {"reduction", "proof"}:
        return declared
    if declared == "supporting proof":
        return "proof"
    kinds = {node["kind"] for node in matched}
    if "hypothesis" in kinds or re.fullmatch(r"Fractal59\.(?:conjecture\d+|(?:deletedCells|thueMorse)FamilyConjecture)", name):
        return "hypothesis"
    if name.endswith(".PositiveOddWindow"):
        return "hypothesis"
    if "reduction" in kinds or name in {
        "CollatzSurvivorExhaustion.allHit_iff_finiteExhaustion",
        "CollatzSurvivorExhaustion.collatz_iff_finiteExhaustion",
        "CollatzHarmonicCriterion.forced_iff_no_injective",
        "CollatzHarmonicCriterion.collatz_of_certificate",
    }:
        return "reduction"
    if historical and historical.get("category") == "Registered reduction" and name.endswith(".main"):
        return "reduction"
    if declared in {"lemma", "theorem"} or "proof" in kinds:
        return "proof"
    return declared or "definition"


def graph_ref(topic, node):
    fields = ("id", "kind", "title", "credit", "status", "graph", "declaration")
    return {"topic": topic, **{key: node[key] for key in fields if key in node}}


def md(text):
    return str(text).replace("|", "\\|").replace("\n", " ")


def markdown_path(output, repo, file):
    return quote(Path(os.path.relpath(repo / file, output)).as_posix(), safe="/.#")


def render_docs(output, repo, modules, obligations, dependency_graph):
    groups = defaultdict(list)
    for module in modules:
        groups[module["package"]].append(module)
    credit = (
        f'**{AUTHOR["name"]}** · {AUTHOR["affiliation"]} · '
        f'[ORCID 0009-0008-8073-5416]({AUTHOR["orcid"]})'
    )
    index = [
        "# Modular Collatz and Beal research",
        "", credit, "",
        "Each component names its declarations, source, research evidence, and direct module imports. "
        "A checked definition records a statement. An open obligation still requires a proof. "
        "Registered proofs and reductions retain their observed venue status.",
        "",
        "[Machine-readable catalogue](catalogue.json) · [Module dependency graph](dependencies.json) · "
        "[Hypotheses and their parent reductions](hypotheses.md)",
        "",
        "| Package | Reusable source modules | Indexed declarations |",
        "| --- | ---: | ---: |",
    ]
    incoming = defaultdict(list)
    for edge in dependency_graph:
        incoming[edge["to"]].append(edge["from"])
    for package, rows in sorted(groups.items()):
        path = f"{package}.md"
        index.append(f"| [{md(package)}]({path}) | {len(rows)} | {sum(len(row['declarations']) for row in rows)} |")
        topic = rows[0]["topic"]
        docs = [
            f"# {package}", "", credit, "",
            f"[Modular catalogue](README.md) · [{topic.capitalize()} research dependency graph]"
            f"({markdown_path(output, repo, f'reasoningtraces/{topic}/graph.json')})",
            "",
        ]
        for module in rows:
            primary = module["declarations"][0]["name"]
            docs.extend([
                f'<a id="{module["anchor"]}"></a>',
                f'## `{primary}`',
                "",
                f'Import `{module["module"]}` · [Lean source]({markdown_path(output, repo, module["path"])})',
                "",
            ])
            if locator := module.get("source_link"):
                if not locator.startswith("https://"):
                    locator = markdown_path(output, repo, locator)
                docs.extend([f"[Pinned research source]({locator})", ""])
            if register := module.get("proposal_register"):
                docs.extend([f"[Published rule proposal register]({register})", ""])
            if module["contributors"]:
                docs.extend(["Credit " + " · ".join(md(credit) for credit in module["contributors"]), ""])
            if module["also_used_in"]:
                docs.extend([
                    " · ".join(
                        f'[Registered source]({pinned_lines(row["source"], row["start_line"], row["end_line"])})'
                        for row in module["also_used_in"]
                    ),
                    "",
                ])
            module_links = []
            for depends in incoming[module["id"]]:
                pkg, imported = depends.split(":", 1)
                module_links.append(f'[`{imported}`]({pkg}.md#{anchor("module", depends)})')
            if module_links:
                docs.extend(["Imports " + " · ".join(module_links), ""])
            for declaration in module["declarations"]:
                shown = f'`{declaration["name"]}` · {declaration["role"]}'
                if declaration.get("mathematical_status"):
                    shown += f' · {declaration["mathematical_status"].replace("_", " ")}'
                docs.extend([f"- {shown}"])
                if resolution := declaration.get("registered_resolution"):
                    docs.append(f"  - [Registered resolution]({resolution})")
                report = declaration.get("check")
                if report:
                    axiom_text = ", ".join(f'`{x}`' for x in report["axioms"]) or "No axioms"
                    docs.append(f'  - {axiom_text}. [Codespaces report]({markdown_path(output, repo, report["report"])})')
                if declaration["papers"]:
                    shown_papers = []
                    for paper in declaration["papers"]:
                        shown_paper = f'[{md(paper["title"])}]({paper["url"]})'
                        if paper["scope"] == "related_research":
                            shown_paper += " (related work)"
                        venues = {"alphaxiv": "alphaXiv", "zenodo": "Zenodo", "ccc_catalogue": "CCC"}
                        records = [
                            f'[{venues[item["kind"]]}]({item["url"]})'
                            for item in paper["venues"] if item["status"] != "unresolved"
                        ]
                        if records:
                            shown_paper += " · " + " · ".join(dict.fromkeys(records))
                        shown_papers.append(shown_paper)
                    docs.append("  - " + " | ".join(shown_papers))
                if declaration["pull_requests"]:
                    docs.append("  - " + " · ".join(
                        f'[#{pr["url"].rsplit("/", 1)[-1]}]({pr["url"]}) ({pr["scope"].replace("_", " ")})'
                        for pr in declaration["pull_requests"]
                    ))
                if declaration["graph_nodes"]:
                    docs.append("  - " + " · ".join(
                        f'[{md(node["id"])}]({markdown_path(output, repo, node["graph"])})'
                        for node in declaration["graph_nodes"]
                    ))
            docs.append("")
        (output / path).write_text("\n".join(docs).rstrip("\n") + "\n")
    (output / "README.md").write_text("\n".join(index).rstrip("\n") + "\n")
    hypotheses = ["# Hypotheses and parent reductions", "", credit, "", "[Modular catalogue](README.md)", "",
                  "The cited graph gives each obligation’s exact statement and scope.", ""]
    for row in obligations:
        title = row.get("title", row["id"])
        hypotheses.extend([
            f'### {md(title)}',
            "",
            f'`{row["id"]}` · {row["status"].replace("_", " ")}',
            "",
            f'[Original {row["topic"].capitalize()} dependency graph]({markdown_path(output, repo, row["graph"])})'
        ])
        if row.get("statement"):
            hypotheses.extend(["", "```lean" if row["statement_is_lean"] else ""])
            hypotheses.append(str(row["statement"]))
            if row["statement_is_lean"]:
                hypotheses.append("```")
        if row["parents"]:
            hypotheses.extend(["", "Used by " + " · ".join(
                f'`{parent["id"]}` ({parent["relation"].replace("_", " ")})' for parent in row["parents"]
            )])
        if row["modules"]:
            hypotheses.extend(["", " · ".join(
                f'[{md(module["module"])}]({module["package"]}.md#{module["anchor"]})'
                for module in row["modules"]
            )])
        if row["related_author_records"]:
            hypotheses.extend(["", " · ".join(
                f'[{md(record["label"])}]({record["url"]})'
                for record in row["related_author_records"]
            )])
        hypotheses.append("")
    (output / "hypotheses.md").write_text("\n".join(hypotheses).rstrip("\n") + "\n")


def run(args):
    repo = args.repo.resolve()
    output = args.output.resolve()
    config = read_json(args.sources)
    file_info = {(row["package"], row["path"]): row for row in config["files"]}
    proposal_prs = read_json(args.proposals)
    nodes, graph_names, graph_edges, graph_urls = load_graphs(repo)
    archive = archive_index(args.archive or repo / "left-to-solve/manifest.json")
    prs, papers, paper_urls = load_records(repo)
    audits = load_audits(repo, args.axioms)
    rows = list(original_rows(repo, args.maps, args.default_package))
    counts = Counter(row["id"] for row in rows)
    if duplicates := [key for key, count in counts.items() if count > 1]:
        raise ValueError(f"Duplicate module keys: {duplicates}")
    module_ids = {row["id"] for row in rows}
    modules, edges = [], []
    for row in sorted(rows, key=lambda row: row["id"]):
        package, topic = row["package"], row["topic"]
        source = row["original_source"]
        file = file_info.get(original_file_key(row), {})
        origin_hits = archive.get(source, []) or archive.get(row["source_url"], [])
        if not origin_hits and source.startswith("left-to-solve/"):
            origin_hits = archive.get(source.removeprefix("left-to-solve/"), [])
        pr_candidates = links(file.get("exact_prs", []), "source_pr")
        pr_candidates += links(file.get("related_prs", []), "related_pr")
        paper_candidates = [(item, "companion_paper") for item in file.get("papers", [])]
        paper_candidates += [(item, "related_research") for item in row["papers"]]
        registered_sources = {
            "291799": "/reductions/BealConjecture.beal_conjecture.R1.H2.R2.H1.R1.H2.R1.H1.R1.lean",
            "248456": "/proofs/BealConjecture.beal_conjecture.R1.H2.R1.H1.R1.H2.lean",
        }
        source_occurrences = [source] + [record["source"] for record in row["also_used_in"]]
        for url in row["pull_requests"]:
            suffix = registered_sources.get(url.rsplit("/", 1)[-1])
            exact = row["archive_primary"] == url or (
                suffix and any(value.startswith("https://") and value.endswith(suffix) for value in source_occurrences)
            )
            pr_candidates += links([url], "source_pr" if exact else "related_pr")
        for record, source_file in origin_hits:
            pr_candidates += links([record["url"]], "source_pr")
            paper_candidates += [(url, "related_research") for url in record.get("relatedLinks", [])]
        declared = []
        for raw in row["decls"]:
            if isinstance(raw, str):
                raw = {"name": raw}
            name = raw.get("name", raw.get("declaration"))
            if not name:
                raise ValueError(f'Missing declaration in {row["id"]}')
            upstream = raw.get("upstream_declaration", raw.get("upstream_name")) or next(
                (item.get("upstream_declaration") for item in row["decls"]
                 if isinstance(item, dict) and item.get("declaration") == name and item.get("upstream_declaration")),
                None,
            ) or (row.get("upstream_declaration") if len(row["decls"]) == 1 else None) or name
            explicit = list(raw.get("graph_ids") or row["graph_ids"])
            if upstream not in {"OMA.solution", "solution", "main"}:
                explicit.extend(graph_names.get((topic, upstream), []))
                if name != upstream:
                    explicit.extend(graph_names.get((topic, name), []))
            if name.startswith("Fractal59."):
                explicit.append("LP14")
            matched = [nodes[(topic, key)] for key in dict.fromkeys(explicit) if (topic, key) in nodes]
            declared_role = raw.get("role") or raw.get("kind") or row["role"]
            role = proof_role(topic, name, declared_role, matched, origin_hits[0][0] if origin_hits else None)
            current_prs, current_papers = pr_candidates[:], paper_candidates[:]
            rule = re.search(r'Fractal59\.(?:rule|conjecture)(\d{2})(?:$|_)', name)
            if rule and rule[1] in proposal_prs:
                current_prs += links([proposal_prs[rule[1]]], "rule_proposal")
            if not matched:
                graph_ids = [
                    key
                    for value, scope in current_papers
                    if (paper := paper_evidence(value, papers, paper_urls, scope))
                    for key in graph_urls[(topic, url_key(paper["url"]))]
                ]
                matched = [nodes[(topic, key)] for key in dict.fromkeys(graph_ids)]
            records = list(matched)
            for node in matched:
                for neighbor, relation in graph_edges[(topic, node["id"])]:
                    if relation in {"formal_evidence_for_scope", "required_hypothesis", "required_by", "conditional_implication"}:
                        records.append(nodes[(topic, neighbor)])
            for node in records:
                for url in list_node_urls(node):
                    key = url_key(url)
                    if key in prs:
                        current_prs += links([url], "graph_related_pr")
                    if key in paper_urls:
                        current_papers.append((url, "related_research"))
            publication_rows = [
                item for value, scope in current_papers
                if (item := paper_evidence(value, papers, paper_urls, scope)) is not None
            ]
            publication_rows = list(reversed(distinct(reversed(publication_rows), lambda item: item["id"])))
            current_prs = list(reversed(distinct(reversed(current_prs), lambda item: url_key(item["url"]))))
            current_prs = [enrich_pr(item, prs) for item in current_prs]
            is_open = not row["registered_resolution"] and role == "hypothesis" and (
                rule or declared_role == "open hypothesis"
                or "open" in str(raw.get("status", row["source_scope"])).lower()
                or any("open" in node.get("status", "").lower() for node in matched)
                or name.endswith(("FamilyConjecture", ".PositiveOddWindow"))
            )
            check = audits.get((package, name))
            if check:
                check = {key: value for key, value in check.items() if key != "constants"}
            declared.append({
                "name": name,
                "upstream_declaration": upstream,
                "role": role,
                "original_line": raw.get("source_line", raw.get("start_line")),
                "mathematical_status": "open_obligation" if is_open else (
                    str(row["source_scope"]).removeprefix("registered_hypothesis_with_")
                    if row["registered_resolution"] else None
                ),
                "registered_resolution": row["registered_resolution"],
                "check": check,
                "papers": publication_rows,
                "pull_requests": current_prs,
                "graph_nodes": [graph_ref(topic, node) for node in matched],
                "contribution_scope": raw.get("scope", raw.get("status", row["source_scope"])),
            })
        module = {key: val for key, val in row.items() if key not in {
            "decls", "papers", "pull_requests", "graph_ids", "role", "source_scope", "source_package", "source_url", "upstream_declaration", "archive_primary", "registered_resolution"
        }}
        module["source_link"] = original_locator(row, config["original_release_revision"])
        if register := file.get("proposal_register"):
            module["proposal_register"] = register
        if origin_hits and not module["source_hash"]:
            module["source_hash"] = origin_hits[0][1].get("archiveSha256")
        module["sha256"] = hashlib.sha256((repo / row["path"]).read_bytes()).hexdigest()
        module["anchor"] = anchor("module", row["id"])
        module["declarations"] = declared
        modules.append(module)
        for imported in row["imports"]:
            imported_id = imported if imported in module_ids else f"{package}:{imported}"
            if imported_id in module_ids:
                edges.append({"from": imported_id, "to": row["id"], "relation": "lean_import"})
    module_by_graph_node = defaultdict(list)
    for module in modules:
        for declaration in module["declarations"]:
            if declaration["role"] == "hypothesis":
                for node in declaration["graph_nodes"]:
                    module_by_graph_node[(node["topic"], node["id"])].append({
                        key: module[key] for key in ("package", "module", "anchor")
                    })
    obligations = []
    for (topic, node_id), node in sorted(nodes.items()):
        if node["kind"] != "hypothesis":
            continue
        related = {}
        peers = [node] + [
            nodes[(topic, neighbor)] for neighbor, relation in graph_edges[(topic, node_id)]
            if relation in {"required_hypothesis", "required_by", "assumed_by", "formal_evidence_for_scope"}
        ]
        for peer in peers:
            for url in list_node_urls(peer):
                if record := prs.get(url_key(url)):
                    related[url] = {"url": url, "label": record["title"]}
                elif paper := paper_urls.get(url_key(url)):
                    related[url] = {"url": paper["url"], "label": paper["title"]}
        obligations.append({
            **graph_ref(topic, node),
            "id": node_id,
            "status": node.get("status", "status_unrecorded"),
            "statement": node.get("lean", node.get("statement")),
            "statement_is_lean": bool(node.get("lean")),
            "parents": [
                {"id": neighbor, "relation": relation}
                for neighbor, relation in graph_edges[(topic, node_id)]
                if relation in {"required_hypothesis", "required_by", "assumed_by"}
            ],
            "modules": module_by_graph_node[(topic, node_id)],
            "related_author_records": list(related.values()),
        })
    decl_ids = {
        (row["package"], declaration["name"]): f'{row["id"]}/{declaration["name"]}'
        for row in modules for declaration in row["declarations"]
    }
    proof_edges = []
    for (package, name), target in sorted(decl_ids.items()):
        for dependency in audits.get((package, name), {}).get("constants", []):
            if source := decl_ids.get((package, dependency)):
                if source != target:
                    proof_edges.append({"from": source, "to": target, "relation": "lean_constant_dependency"})
    if args.require_audits:
        remaining = [
            f'{module["package"]}:{declaration["name"]}'
            for module in modules for declaration in module["declarations"] if not declaration["check"]
        ]
        if remaining:
            raise SystemExit(f"{len(remaining)} declarations lack fresh Codespaces reports: {', '.join(remaining[:12])}")
    output.mkdir(parents=True, exist_ok=True)
    write_json(output / "dependencies.json", {
        "modules": [
            {"id": row["id"], "path": row["path"], "declarations": [x["name"] for x in row["declarations"]]}
            for row in modules
        ],
        "edges": edges,
        "declaration_edges": proof_edges,
        "external_import_scope": "Each catalogue module retains its full import list, including library and compatibility modules outside these edges.",
    })
    write_json(output / "catalogue.json", {
        "schema_version": 1,
        "contributor": AUTHOR,
        "module_count": len(modules),
        "declaration_count": sum(len(row["declarations"]) for row in modules),
        "modules": modules,
        "registered_hypotheses": obligations,
    })
    render_docs(output, repo, modules, obligations, edges)
    all_declarations = [item for module in modules for item in module["declarations"]]
    print(f"Indexed {len(modules)} source modules, {len(all_declarations)} declarations, "
          f"{len(edges)} import edges, {len(proof_edges)} observed declaration edges, and "
          f"{len(obligations)} graph hypotheses. {sum(bool(x['check']) for x in all_declarations)} "
          f"declarations have fresh reports.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo", required=True, type=Path)
    parser.add_argument("--output", required=True, type=Path)
    parser.add_argument("--sources", default=HERE / "sources.json", type=Path)
    parser.add_argument("--proposals", default=HERE / "fractal-proposals.json", type=Path)
    parser.add_argument("--archive", type=Path)
    parser.add_argument("--default-package", help="Package for legacy manifest rows.")
    parser.add_argument("--axioms", action="append", default=[], metavar="PACKAGE=REPORT")
    parser.add_argument("--require-audits", action="store_true")
    parser.add_argument("maps", metavar="COMPONENT_MAP", nargs="+", type=Path)
    run(parser.parse_args())
