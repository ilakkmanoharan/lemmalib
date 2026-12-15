Add `pow_mul_eq_pow_mul_add_geom_sum₂_of_mul_succ_eq` for finite recurrences `d * u (j + 1) = a * u j + c` in a commutative ring. The formula expresses `d^n * u n` by a two-variable geometric sum and applies even when `d` is zero or noninvertible. Its integer specialization recovers the block identity used in my repeating-parity work. [Left to Solve #251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) · [Repeating-Parity Collatz paper](https://sci-layer.vercel.app/articles/collatz-repeat-parity)

---

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

GitHub Codespaces built `Mathlib.Algebra.Ring.GeomSum` with Lean 4.37.0-rc2 and checked the exact integer specialization. The kernel report is `[propext, Classical.choice, Quot.sound]`.

OpenAI Codex inspected the Mathlib API, wrote the generalized Lean proof and the specialization audit, ran the Codespaces checks, and drafted this description. I reviewed the statement and proof.