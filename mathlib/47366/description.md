Add `Function.exists_iterate_mem_inter_periodicPts_of_infinite_preimage`. If an orbit visits a finite set infinitely often, some iterate is a periodic point in that set. Absent a periodic visit, the map from visit times to orbit values is injective, so the finite-set preimage lemma gives a contradiction. This abstracts the bounded-return step from my cofinal-amplification work. [Left to Solve #278119](https://github.com/lefttosolve2/open-math-agents/pull/278119) · [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates)

---

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

GitHub Codespaces built `Mathlib.Dynamics.PeriodicPts.Lemmas` with Lean 4.37.0-rc2 and checked the specialization to natural-number iterates bounded by the same constant at arbitrarily late times. The kernel report is `[propext, Classical.choice, Quot.sound]`.

OpenAI Codex inspected the Mathlib API, wrote the generalized Lean proof and specialization audit, ran the Codespaces checks, and drafted this description. I reviewed the statement and proof.