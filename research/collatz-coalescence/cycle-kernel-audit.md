# Collatz cycle minima audit

Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA. [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

## Checked result

If `3` divides the result of `k` ordinary Collatz steps from `n`, then
`n = 2^k · collatzStep^[k] n`. The odd rule has image `1 mod 3`, so each
predecessor along that trace must be even and equal to twice its successor.
Consequently a positive periodic state with any positive return time
cannot be divisible by three.

The registered cycle-corridor hypothesis has 19 classes modulo 256.
Each has one lift in each class modulo 3. The new reduction proves that
the 19 lifts divisible by three cannot be periodic and gives two residual
hypotheses, one for each nonzero residue modulo three. It retains the exact
registered bounds, power inequalities, return equation, and descent conclusion.
Both residual hypotheses are open. [Exact registered parent](https://github.com/lefttosolve2/open-math-agents/blob/main/reductions/CollatzConjecture.collatz_conjecture.R1.H2.R1.H3.R3.lean)

The supporting module also proves that any periodic orbit minimum above one
belongs to residues `7, 31, 47, 59, 71, 79, 91, 95 mod 96`. It uses explicit
shortcut descents in classes `3, 11, 19, 23 mod 32` and translates every
shortcut trace into an ordinary Collatz iterate.

## Verification on December 16, 2026

- Lean `leanprover/lean4:v4.33.1`, Lean release commit
  `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`, Mathlib
  `0df444a360eaa60ab8c11dca51a86af692955474`.
- Focused GitHub Codespaces replay compiled the proof body against verbatim
  copies of the pinned ordinary `collatzStep` and the registered `H3`.
  The reduction and supporting module both exited successfully.
  The focused replay checked the declarations using selective imports.
  Full checker integration is a separate verification step.
- `#print axioms` returned exactly `[propext, Classical.choice, Quot.sound]`
  for `OMA.R_CollatzConjecture_collatz_conjecture_R1_H2_R1_H3_R3_H3_R3.main`
  and for `CollatzCycleModThree.iterate_multiple_three_trace`,
  `CollatzCycleModThree.periodic_not_multiple_three`,
  `CollatzCycleModThree.periodic_minimum_mod96`,
  `CollatzCycleModThree.periodic_descent_of_mod96`,
  `CollatzCycleModThree.nontrivial_periodic_minimum_mod96`, and
  `CollatzCycleModThree.periodic_descent_of_two_mod96_families`.
- The current Left to Solve linter returned `ok: true` with no errors
  for the final submission file. It extracted both exact hypotheses,
  the target `OMA.R_CollatzConjecture_collatz_conjecture_R1_H2_R1_H3_R3.H3`,
  and prerequisite `reductions/CollatzConjecture.collatz_conjecture.R1.H2.R1.H3.R3.lean`.
  The prerequisite source matched GitHub blob
  `00994a075d750bee6a769298b048be666794019a`. The replay used Formal Conjectures
  source pin `9097e2f90e66d2f6244209cb1c07f7120d17ec53`.
- SHA-256 of the official-import candidate is
  `c96129a45bc22c97a543d5f7f8f526d58df34fa3c611947d09279436d595e4c9`.
  The focused Lean checker copy of the reduction is
  `4d5e858076ca72268c8624d9ba68bb5da2b4f927ed097dd4835e5ea443b33e5a`.
  The focused supporting replay is
  `c4004f42bf892af2c52052ac0390c5aaacbbb5e8d5775f14f0b4372e901bea96`.

Formalization was assisted by OpenAI Codex.
