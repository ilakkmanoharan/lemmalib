Add `Collatz.exists_even_count_window_of_shifted_tail` from the merged Left to Solve reduction. The finite branch uses the 240-step certificate. For the unbounded branch the first two ordinary steps from an eligible odd seed contribute one even input and reach `(3*n+1)/2`. The assumed shifted count bound then gives the desired nonempty parity window. The shifted-tail hypothesis remains open and is an explicit premise. [Left to Solve #225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) · [Diff containing only the dependent module](https://github.com/ilakkmanoharan/mathlib4/compare/collatz-archive-parity-certificate...collatz-archive-shifted-tail-reduction)

[The Collatz Research Record, 32,768 split and shifted-tail hypothesis](https://sci-layer.vercel.app/articles/collatz-research-record) · [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) · [Exact reductions for ordinary Collatz orbits, related refinements of the shifted tail](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions)

---

- [x] depends on: #47367

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

GitHub Codespaces built `Archive.Collatz.ParityTailReduction` with Lean 4.37.0-rc2. The kernel report is `[propext, Classical.choice, Quot.sound]`.

OpenAI Codex ported my checked reduction to the Archive, wrote the audit, ran the Codespaces checks, and drafted this description. I reviewed the port and proof.