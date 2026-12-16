# Release verification

GitHub Codespaces replayed all 11 packages on December 16, 2026. The [original module inventory](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/modules.json) identifies 79 Lean source files by SHA-256 and lists their toolchains. The [package provenance](package-inventory.json) connects the exact source to the original papers and filings.

| Package | Fresh Codespaces check |
| --- | --- |
| [SAT resolution](sat-resolution-replay/) | Lean 4.33.1 passed the 31-module trust-zero replay. The checker audited 1,831 theorem constants and allowed only `propext`, `Classical.choice`, and `Quot.sound`. The [declaration ledger](sat-resolution-replay/declarations.json) identifies 616 named theorems and 17 examples in these sources. |
| [Beal local arithmetic](beal-local/) | Lean 4.33.1 built both local source modules. |
| [Beal normalization](beal-normalization/) | Lean 4.33.1 replayed normalization and branch composition against the exact Formal Conjectures proposition extracted from its pinned source. The [axiom report](beal-normalization/AXIOMS-codespaces-2026-12-16.txt) records the results. The Diophantine bridges also passed standalone trust-zero replay. |
| [Analytic Collatz](collatz-analytic/) | Lean 4.33.1 built the odd-window, harmonic-criterion, and survivor-exhaustion modules. |
| [Finite Collatz parity words](collatz-finite-parity/) | Lean 4.36.0 built `ParityWord`. All 32 named checks matched the [archived axiom reports](collatz-finite-parity/AXIOMS.txt). [Codespaces report](collatz-finite-parity/AXIOMS-codespaces-2026-12-16.txt) |
| [Fractal arithmetic](collatz-fractal59/) | Lean 4.33.1 built `Fractal59` and printed the included axiom reports. |
| [Synchronized Collatz seeds](collatz-synchronized-quota/) | Lean 4.33.1 built the solution and replayed the eight named audits. |
| [Lonely Runner](lonely-runner/) | Lean 4.33.1 built the 26 pinned source modules covering endpoint grids, interval survival, pair selection, and finite certificates. |
| [Tensor foundations](tensor-foundations/) | Lean 4.33.1 built the descent, repeated-residue, and ternary arithmetic modules. |
| [Ternary mixed blocks](ternary-mixed-blocks/) | Lean 4.36.0 built `MixedBlocks`. All 14 named checks matched the [archived axiom reports](ternary-mixed-blocks/AXIOMS.txt). [Codespaces report](ternary-mixed-blocks/AXIOMS-codespaces-2026-12-16.txt) |
| [Universe as Computation](universe-as-computation/) | Lean 4.33.1 built the six modules for the named symbolic dynamics, stochastic-process, and physical-model contributions. |

Run `python3 lean/compare_axioms.py` after building the two pinned Lean 4.36.0 packages to repeat the comparison with the archived axiom sets. The [historical archives](../archive-readme-2026-12-15.md) record checks for submissions at their original venue pins.
