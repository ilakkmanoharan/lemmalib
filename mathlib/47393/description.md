Add `Function.iterate_injOn_notMem_periodicPts`. If two distinct times `m < n` give the same iterate, then `n - m` is a positive period of that point. Thus an orbit is injective on the times whose values lie outside `Function.periodicPts`.

The lemma extracts the unequal-length obstruction used in the [shorter Syracuse source-injection proof](https://github.com/lefttosolve2/open-math-agents/pull/291789), a shortening of the [accepted proof](https://github.com/lefttosolve2/open-math-agents/pull/265230). It can also replace the local periodicity argument in the [finite-return PR #47366](https://github.com/leanprover-community/mathlib4/pull/47366). [Research preprint and earlier attribution](https://sci-layer.vercel.app/articles/syracuse-inverse-word-source-injection)

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

GitHub Codespaces built `Mathlib.Dynamics.PeriodicPts.Defs` and checked both applications with warnings treated as errors on Mathlib `28abb374316851c5ad0d846fde4dd78a8d818faf` and Lean 4.37.0-rc2. The new library lemma reports `[propext]`.

OpenAI Codex inspected the library API, wrote the Lean extraction and replay audit, ran the Codespaces checks, and drafted this description. The contributor confirmed she understands the proof and can explain it.
