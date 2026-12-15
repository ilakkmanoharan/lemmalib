Add two related results for the ternary Collatz map. Seed 4 has least period seven. For an itinerary with three expansions followed by a contraction, the fourth iterate is smaller than the seed exactly when the seed differs from 4. Seed 4 has endpoint 5. The Archive module checks the exact cycle and the sharp block result using Mathlib’s periodic-point API and a finite kernel certificate for the small cases. Universal entry into the cycle remains open. [Least-period proof, Left to Solve #251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) · [Sharp ternary block proof](https://github.com/ilakkmanoharan/open-math-agents/pull/6) · [Ternary mixed-block paper](https://sci-layer.vercel.app/articles/ternary-mixed-block-descent)

[A Lean Formalization of the Ternary Seven-Cycle’s Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period)

---

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

GitHub Codespaces built `Archive.Collatz.TernarySevenCycle` with Lean 4.37.0-rc2 and checked all four original statements. The trace and exceptional endpoint are axiom-free. The least-period and sharp-block theorems report `[propext, Classical.choice, Quot.sound]`.

OpenAI Codex adapted my checked proofs to Mathlib’s Archive and periodic-point API, wrote the companion audit, ran the Codespaces checks, and drafted this description. I reviewed the statement and proof.