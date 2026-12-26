# Native CNF restriction proof

Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA. [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416).

The submitted roadmap amendment is [TauCetiRoadmap #6528](https://github.com/TauCetiProject/TauCetiRoadmap/pull/6528). The native Lean proof is ready for a library PR when the roadmap target lands. OpenAI Codex assisted with porting and verification.

GitHub Codespaces built the candidate against the native `Clause.lean` and `Restriction.lean` sources from Tau Ceti commit `c3634970602cfda496efbee292a0eebe0784534c`, with the unmodified Lake configuration and manifest from that same commit. Mathlib was pinned to `a7bad5ae42e320dcf36ebf887120108d5239c727` and Lean 4.37.0-rc2 to `97c12b4b3a30da846df0acb6ea9bedffa21428ea`. The isolated project reused the same pinned dependency checkouts and kernel-version cache.

To reproduce on that revision in Codespaces, place `RestrictionBoundary.lean` at `TauCeti/Logic/Propositional/RestrictionBoundary.lean` and the check file at the project root.

```sh
lake exe cache get Mathlib.Algebra.BigOperators.Group.Finset.Sigma Mathlib.Data.Finset.Sups Mathlib.Data.Finset.Union Mathlib.Data.Finset.Piecewise
lake build +TauCeti.Logic.Propositional.RestrictionBoundary
lake env lean CheckRestrictionBoundary.lean
```

The pinned project settings enable the Mathlib standard lint set and treat warnings as errors. The focused library target finished successfully across 1,702 jobs. The separate check file proved all four finite examples using Lean's kernel reduction and printed:

```text
'TauCeti.Propositional.CNF.restrict_eq_of_agree_on_boundary' depends on axioms: [propext, Classical.choice, Quot.sound]
```

- `RestrictionBoundary.lean` SHA-256 `d414cc7407bf295f0f7dd2b88f4b131a4c802e040435d607f522e9ac2efab8f7`
- `CheckRestrictionBoundary.lean` SHA-256 `a106aaa0235b390e8b969a3d0a097e47c845f5a5ec7dd8e5ef12c2585885db3e`
