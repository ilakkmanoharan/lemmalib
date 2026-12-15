Add `Function.iterate_eq_iterate_birkhoffSum`. When a step of `g` takes a state-dependent number of steps of `f`, the `n`th iterate of `g` is the iterate of `f` at the sum of those step lengths along the `g` orbit. The specialization recovers the ordinary-versus-shortcut Collatz clock, where each shortcut step uses one or two ordinary steps according to parity. [Left to Solve #289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) · [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions)

---

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

GitHub Codespaces built `Mathlib.Dynamics.BirkhoffSum.Basic` with Lean 4.37.0-rc2 and checked the Collatz specialization with warnings treated as errors. The kernel report is `[propext, Classical.choice, Quot.sound]`.

OpenAI Codex inspected the existing Mathlib API, wrote the generalized proof and the specialization audit, ran the Codespaces checks, and drafted this description. I reviewed the statement and proof.