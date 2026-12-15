Add `WellFounded.exists_iterate_of_descends`. If from each state some iterate either satisfies the target predicate or decreases in a well-founded relation, every orbit reaches the target. The proof uses well-founded induction and composes the two iterate counts with `Function.iterate_add_apply`. This generalizes the rank-descent argument used in my Collatz work. [Arithmetic Geometry of Collatz Dynamics](https://sci-layer.vercel.app/articles/arithmetic-geometry-collatz-dynamics)

---

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

GitHub Codespaces built `Mathlib.Logic.Function.Iterate` with Lean 4.37.0-rc2 and checked the specialization to a natural-valued rank. The kernel reports `[Classical.choice]`.

OpenAI Codex checked the upstream API, wrote the Mathlib adaptation, ran the Codespaces checks, and drafted this description.
