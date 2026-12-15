Add `Function.hittingAfter_eq_hittingAfter_iff`. If `t₀ ≤ t₁`, delaying the start from `t₀` to `t₁` leaves the first hitting time unchanged exactly when `t₁` is at most that first hitting time. The formula also covers paths that never hit. The companion check recovers the first-hit rank construction under the hypothesis that every orbit reaches its target. [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates)

---

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

GitHub Codespaces built `Mathlib.Dynamics.HittingTime` with Lean 4.37.0-rc2 and checked the first-hit rank specialization with warnings treated as errors. The kernel report is `[propext, Classical.choice, Quot.sound]`.

OpenAI Codex inspected the existing Mathlib API, wrote the one-lemma change and the first-hit rank audit, ran the Codespaces checks, and drafted this description. I reviewed the statement and proof.