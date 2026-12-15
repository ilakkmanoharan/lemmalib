The ordered-ring lemma `two_mul_geom_sum_le` bounds twice the sum of the powers from `0` through `n` by `(n+1) * (1 + x^n)` for `x ≥ 0`. It pairs the exponents `i` and `n-i`.

From the contributor's proof review: “If \(x \geq 1\), both powers are at least 1, so both differences are nonnegative. If \(0 \leq x \leq 1\), both powers are at most 1, so both differences are nonpositive. Therefore, their product is always nonnegative.” The specialization recovers the paper's rational ninth-power inequality. [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) · [Source Left to Solve PR #277414](https://github.com/lefttosolve2/open-math-agents/pull/277414)

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

GitHub Codespaces built `Mathlib.Algebra.Order.Ring.GeomSum` with Lean 4.37.0-rc2 and checked the rational specialization. The new lemma reports `[propext, Classical.choice, Quot.sound]`.

AI disclosure. OpenAI Codex inspected the geometric-sum API, wrote the general Lean proof and replay audit, ran the Codespaces checks, and drafted this description. The contributor reviewed the proof and supplied the quoted explanation.
