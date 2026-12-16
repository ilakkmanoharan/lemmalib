#!/usr/bin/env python3
"""Replay a Lean module closure from its source using a pinned dependency environment."""

import argparse
from concurrent.futures import FIRST_COMPLETED, ThreadPoolExecutor, wait
from graphlib import TopologicalSorter
import os
from pathlib import Path
import re
import subprocess
import tomllib

IMPORT = re.compile(r"^(?:(?:meta|public|private) )*import ([\w'.]+)", re.MULTILINE)


def replay(package, build, inherited, roots, jobs):
    build.mkdir(parents=True, exist_ok=True)
    toolchain = (package / "lean-toolchain").read_text().strip()
    config = tomllib.loads((package / "lakefile.toml").read_text())
    options = [
        f"-D{key}={str(value).lower() if isinstance(value, bool) else value}"
        for key, value in config.get("leanOptions", {}).items()
        if not isinstance(value, dict) and not key.startswith("weak.")
    ]
    sources = {}
    graph = {}

    def add(module):
        if module in graph:
            return
        source = package / Path(*module.split(".")).with_suffix(".lean")
        if not source.is_file():
            return
        children = [
            name for name in IMPORT.findall(source.read_text())
            if (package / Path(*name.split(".")).with_suffix(".lean")).is_file()
        ]
        sources[module] = source
        graph[module] = set(children)
        for child in children:
            add(child)

    for module in roots:
        add(module)
        if module not in graph:
            raise FileNotFoundError(f"Missing root module {module}")
    environment = dict(os.environ, LEAN_PATH=os.pathsep.join([str(build), inherited]))
    sorter = TopologicalSorter(graph)
    sorter.prepare()

    def build_module(module):
        source = sources[module]
        output = build / source.relative_to(package).with_suffix(".olean")
        output.parent.mkdir(parents=True, exist_ok=True)
        result = subprocess.run(
            ["lean", f"+{toolchain}", "-j1", "--trust=0", *options,
             "-o", str(output), str(source.relative_to(package))],
            cwd=package, env=environment, text=True, capture_output=True,
        )
        if result.returncode:
            raise RuntimeError(f"{module}\n{result.stdout}{result.stderr}")
        return result.stdout

    with ThreadPoolExecutor(max_workers=jobs) as executor:
        progress = {}
        while sorter.is_active():
            progress.update({executor.submit(build_module, module): module for module in sorter.get_ready()})
            completed, _ = wait(progress, return_when=FIRST_COMPLETED)
            for future in completed:
                module = progress.pop(future)
                result = future.result()
                sorter.done(module)
                print(f"BUILT {module}", flush=True)
                if result.strip():
                    print(result.strip(), flush=True)
    print(f"REPLAY COMPLETE: {len(graph)} modules at {toolchain}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--package", required=True, type=Path)
    parser.add_argument("--build", required=True, type=Path)
    parser.add_argument("--dependency-path", type=Path)
    parser.add_argument("--jobs", type=int, default=2)
    parser.add_argument("roots", nargs="+")
    args = parser.parse_args()
    inherited = args.dependency_path.read_text().strip() if args.dependency_path else ""
    replay(args.package.resolve(), args.build.resolve(), inherited, args.roots, args.jobs)


if __name__ == "__main__":
    main()
