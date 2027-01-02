# Lean verification

GitHub Codespaces, Lean 4.33.1 (commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`).

- Formal Conjectures `9097e2f90e66d2f6244209cb1c07f7120d17ec53`
- Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`

Run the following from the pinned Formal Conjectures checkout, with the argument pointing to the Lean file in this research directory.

```sh
lake env lean -j 1 /path/to/Level32ThreeDivision.lean
```

The check exited with status 0 and printed the following.

```text
'Level32BSD.threeDivisionPolynomial_ne_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The verified statement is `∀ x : ℚ, 3 * x ^ 4 - 6 * x ^ 2 - 1 ≠ 0`. The separate Sha formalization goal remains open in this draft.

## Conditional Sha[3] reductions checked on 2026-12-22

The existing BSD Codespace could not start (GitHub HTTP 402), so the user explicitly authorized a local fallback. In an isolated checkout at the same Formal Conjectures and Mathlib pins, using Lean 4.33.1, `lake env lean Level32ShaFormalReduction.lean` exited 0 and printed:

```text
'Level32Sha.ShaThreeTrivial' depends on axioms: [propext, Classical.choice, Quot.sound]
'Level32Sha.shaThree_of_selmer' depends on axioms: [propext, Classical.choice, Quot.sound]
'Level32Sha.shaThree_of_three_not_dvd_card' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Both theorems remain conditional. The former needs the degree-three Kummer range property and a trivial Selmer group; the latter needs the asserted nondivisibility of the Sha cardinality. These checks do not prove the fixed-curve Sha[3] statement or general BSD. [Private research record](https://github.com/ilakkmanoharan/LemmaPilot/tree/main/research/bsd-h2-selmer-2026-12-21) · [Archived v1](https://github.com/ilakkmanoharan/LemmaPilot/tree/previous-versions/bsd-level32-sha-three-pr-273896-v1/previous%20versions/bsd-level32-sha-three-pr-273896/v1)
