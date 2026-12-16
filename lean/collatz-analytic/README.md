# Analytic reductions for the Collatz conjecture

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

The package separates finite survivor exhaustion, a conditional exclusion of injective orbits, and finite odd-step windows. Each file imports only Lean's bundled `Init`. The [source provenance](Formal/SOURCE-PROVENANCE.json) records the pins, and the adjacent `AXIOMS-*.txt` files contain the source audits. The universal classical Collatz conjecture remains open. [Paper](https://sci-layer.vercel.app/articles/analytic-collatz-reductions)

- `Formal.SurvivorExhaustion` proves the equivalence from finite exhaustion to target entry. [Left to Solve #289150](https://github.com/lefttosolve2/open-math-agents/pull/289150) · [LemmaPilot #26, restricted access](https://github.com/ilakkmanoharan/LemmaPilot/pull/26)
- `Formal.HarmonicCriterion` separates cycle exclusion from absence of injective orbits. [Left to Solve #289164](https://github.com/lefttosolve2/open-math-agents/pull/289164) · [LemmaPilot #27, restricted access](https://github.com/ilakkmanoharan/LemmaPilot/pull/27)
- `Formal.OddWindowArithmetic` proves a finite, integer-arithmetic descent and stopping-time criterion with an explicit odd-window hypothesis. [Left to Solve #289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) · [LemmaPilot #28, restricted access](https://github.com/ilakkmanoharan/LemmaPilot/pull/28)

Run `lake build` in GitHub Codespaces. Lean 4.33.1 is pinned in `lean-toolchain`. Each source can also be checked separately with `lean --trust=0`.
