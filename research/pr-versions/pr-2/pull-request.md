# Modularize the verified Collatz and Beal research components

[Pull request on GitHub](https://github.com/ilakkmanoharan/lemmalib/pull/2)

Opened 2026-12-16T22:37:36Z. GitHub reported state `merged` and head `11ed31dd966487e5786705fd53d16f3bf57146d5` at capture.

## PR description at capture

Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA. [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416).

Reorganizes the existing Collatz and Beal research into 522 declaration-bearing Lean modules, covering 445 Collatz modules and 77 Beal modules. The catalogue links each of the 592 named declarations to the author's work, public PRs, and the dependency record. It has separate records for open hypotheses, conditional reductions, and checked proofs.

GitHub Codespaces replayed the modules with Lean 4.33.1 and 4.36.0. The Collatz reports compare the compiled declarations against the pinned originals. The Beal trust-zero replay checks the exact pinned Formal Conjectures proposition and compares 47 retained signatures or definitions. The Fractal59 axiom reports retain the archived native-evaluation dependencies.

- [Component catalogue](reasoningtraces/modular/README.md)
- [Dependency graph](reasoningtraces/modular/dependencies.json)
- [Codespaces verification](lean/modular-verification.md)

OpenAI Codex assisted with source modularization and verification.


Earlier edits are available only where preserved in GitHub or in the archived snapshots.
