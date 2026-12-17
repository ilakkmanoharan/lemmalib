# Symbolic Collatz CI retry evidence

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 16, 2026

[Left to Solve #303804](https://github.com/lefttosolve2/open-math-agents/pull/303804) and [companion fork #21](https://github.com/ilakkmanoharan/open-math-agents/pull/21) share the same source branch. The original upstream job stopped while pulling `postgres:16` because Docker Hub returned HTTP 429. The companion job passed on v3. [Failed upstream job](https://github.com/lefttosolve2/open-math-agents/actions/runs/49901167400/job/153788268175) · [Passing companion job](https://github.com/ilakkmanoharan/open-math-agents/actions/runs/49940730790/job/153927777966)

| Revision | Parent | Change |
| --- | --- | --- |
| [v3](https://github.com/ilakkmanoharan/open-math-agents/commit/76c75dd345ac83e2664d264dbfa3a75f1c86dbed) | v2 | Original CI observation and Codespaces proof evidence |
| [v4](https://github.com/ilakkmanoharan/open-math-agents/commit/57e385fa1c40d386ebab2377a0b25e619da40a15) | v3 | CI retry commit with an identical Git tree |
| [v5](https://github.com/ilakkmanoharan/open-math-agents/commit/c19a1c1b455880e1159b22ef2fdf8fe491f28fc6) | v4 | Added the hosted-run evidence to the existing research note |

The Lean source and kernel report are byte-identical at all three revisions. The report records Lean 4.33.1, Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`, and `propext`, `Classical.choice`, and `Quot.sound`. [Pinned Lean source](https://github.com/ilakkmanoharan/open-math-agents/blob/c19a1c1b455880e1159b22ef2fdf8fe491f28fc6/research/uac-symbolic-collatz/SymbolicCollatz.lean) · [Pinned kernel report](https://github.com/ilakkmanoharan/open-math-agents/blob/c19a1c1b455880e1159b22ef2fdf8fe491f28fc6/research/uac-symbolic-collatz/SymbolicCollatz.axioms.txt)

## Hosted Actions observations

Observed December 16, 2026 at 07:45 PM CST.

- v4 · Companion fork · in progress · merger, writer, client in progress. [Workflow run](https://github.com/ilakkmanoharan/open-math-agents/actions/runs/49952852543)
- v5 · Left to Solve · in progress · merger, writer, client in progress. [Workflow run](https://github.com/lefttosolve2/open-math-agents/actions/runs/49952948387)
