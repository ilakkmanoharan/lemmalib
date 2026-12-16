# Release verification

GitHub Codespaces replayed the packages below with their pinned toolchains on December 16, 2026. The [module inventory](modules.json) identifies the exact input files by SHA-256.

| Package | Fresh check |
| --- | --- |
| [SAT resolution](sat-resolution-replay/) | Passed the 31-module trust-zero replay. Lean audited 1,831 theorem constants and allowed only `propext`, `Classical.choice`, and `Quot.sound`. The [declaration ledger](sat-resolution-replay/declarations.json) identifies 616 named theorems and 17 examples in these sources. |
| [Beal local arithmetic](beal-local/) | Lean 4.33.1 built both local source modules. |
| [Analytic Collatz](collatz-analytic/) | Lean 4.33.1 built the odd-window, harmonic-criterion, and survivor-exhaustion modules. |
| [Fractal arithmetic](collatz-fractal59/) | Lean 4.33.1 built `Fractal59` and printed the included axiom reports. |
| [Synchronized Collatz seeds](collatz-synchronized-quota/) | Lean 4.33.1 built the solution and replayed the eight named audits. |

The other packages link their original pinned Lean evidence and reports. Their separate release replays are in progress. The [historical archives](../archive-readme-2026-12-15.md) record the source PR checks at their original dependency pins.
