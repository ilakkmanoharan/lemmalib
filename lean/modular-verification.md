# Modular Lean verification

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

GitHub Codespaces replayed 522 declaration-bearing source modules and recorded 592 named declaration checks on December 16, 2026. There are 445 Collatz modules and 77 Beal modules. The counts cover files that declare a definition, proposition, theorem, or supporting result. Existing import paths still provide compatibility entry points.

| Package | Source modules | Named checks | Evidence |
| --- | ---: | ---: | --- |
| [collatz-analytic](collatz-analytic/) | 45 | 47 | [Codespaces declaration report](modular-evidence/collatz-analytic.jsonl) |
| [collatz-fractal59](collatz-fractal59/) | 116 | 183 | [Codespaces declaration report](modular-evidence/collatz-fractal59.jsonl) |
| [collatz-synchronized-quota](collatz-synchronized-quota/) | 32 | 32 | [Codespaces declaration report](modular-evidence/collatz-synchronized-quota.jsonl) |
| [collatz-finite-parity](collatz-finite-parity/) | 53 | 54 | [Codespaces declaration report](modular-evidence/collatz-finite-parity.jsonl) |
| [ternary-mixed-blocks](ternary-mixed-blocks/) | 35 | 35 | [Codespaces declaration report](modular-evidence/ternary-mixed-blocks.jsonl) |
| [collatz-archive-components](collatz-archive-components/) | 164 | 164 | [Codespaces declaration report](modular-evidence/collatz-archive-components.jsonl) |
| [beal-components](beal-components/) | 77 | 77 | [Codespaces declaration report](modular-evidence/beal-components.jsonl) |

The Collatz comparison runs the original and modular Lean sources in separate environments. It compares alpha-normalized kernel types, available transparent definition bodies, and per-declaration kernel axiom sets. The earlier names of formerly private helpers are mapped to the names of their reusable components. The Fractal59 certificates retain the recorded native-evaluation axioms. Every reported axiom is listed in the declaration reports.

The Beal replay checks the exact proposition from pinned Formal Conjectures and the authored local arithmetic, conditional assembly, and registered reduction components. All 77 components compiled at trust level zero. The [Beal replay report](modular-evidence/beal-replay.json) records 47 baseline comparisons and the kernel axiom sets.

[Component catalogue](../reasoningtraces/modular/) · [Import and observed declaration dependency graph](../reasoningtraces/modular/dependencies.json) · [Original release source](https://github.com/ilakkmanoharan/lemmalib/tree/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a)

The catalogue carries the author’s individual paper and PR citations, including citations to related work where a source filing has broader scope. Open hypotheses are Lean proposition definitions and their proof obligations are shown separately.
