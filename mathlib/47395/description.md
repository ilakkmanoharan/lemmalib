Add `Int.midpoint_preserved_of_bounded_corrections`. Suppose three integer states satisfy `a + c = 2 * b` and their next states satisfy `Q * x' = P * x + d` with a common multiplier and denominator. If every correction digit lies in `[lo, hi]` and `2 * (hi - lo) < Q`, the next states and the correction digits both satisfy the midpoint equation.

The old midpoint cancels the common affine term. The remaining second difference of the corrections is divisible by `Q` and has absolute value below `Q`. The proof uses the existing `Int.eq_zero_of_abs_lt_dvd`. The specialization with `P = 78125`, `Q = 65536`, and corrections in `[21, 23]` recovers the midpoint step in Manoharan’s Hilbert-map formalization. [Published arithmetic](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity) · [Pinned Lean evidence](https://github.com/ilakkmanoharan/open-math-agents/blob/91fb95b061ebf385d38da18c8a995c7cffe616c1/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L346-L355) · [Left to Solve research PR #251063](https://github.com/lefttosolve2/open-math-agents/pull/251063)

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

GitHub Codespaces built the modified module and checked the exact Hilbert specialization with warnings treated as errors on Mathlib `bbe0293c6cf7eabb60e77dc00eca90bfa2983483` and Lean 4.37.0-rc2. Both declarations report `[propext, Classical.choice, Quot.sound]`.

OpenAI Codex searched the existing API, wrote the generic proof and its replay, checked them in Codespaces, and drafted this description.
