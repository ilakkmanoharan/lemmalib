Add pow_mul_eq_pow_mul_add_weighted_sum_of_mul_succ_eq. For a finite affine recurrence d * u (i+1) = a * u i + c i in a commutative semiring, it expands d^n * u n as the homogeneous term and a weighted sum of each correction. No cancellation or inverse is required. The induction multiplies the old weights by a and adds d^n * c n. A constant correction recovers the setting of [#47365](https://github.com/leanprover-community/mathlib4/pull/47365).

The checked natural-number specialization comes from the varying-digit fixed-seven Hilbert return. [Published source](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity) · [Original research #251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) · [Lean specialization and proof explanation](https://github.com/ilakkmanoharan/open-math-agents/pull/10).

GitHub Codespaces built Mathlib.Algebra.Ring.GeomSum on Mathlib bbe0293c6cf7eabb60e77dc00eca90bfa2983483 using Lean 4.37.0-rc2. A strict check of the Hilbert specialization passed. The kernel reports propext, Classical.choice, and Quot.sound.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

🤖 OpenAI Codex checked the existing API, extracted and wrote the general lemma and specialization, ran the Codespaces checks, and drafted this description. Ilakkuvaselvi Manoharan confirmed that she understands the induction and can explain it.
