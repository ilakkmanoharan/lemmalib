# Mathlib follow-up for Erdős 590 and the Beal modulo-16 reduction

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

## Erdős 590 · Infinite independent subsets

If a simple graph has finite neighborhoods, every infinite vertex set contains an infinite independent subset. At each step, exclude the finitely many previously chosen vertices and their finite union of neighborhoods. Choose the next vertex in the given infinite set outside those exclusions. The resulting sequence is injective, stays in the given set, and its distinct vertices are pairwise nonadjacent.

This is a reusable extraction of the finite-history argument in Manoharan’s shorter Erdős 590 proof. The original ordinal partition proof is by @TheWaler. The library theorem uses arbitrary vertex types and a specified infinite subset. Mathlib already has the complementary triangle-free neighborhood fact `SimpleGraph.isIndepSet_neighborSet_of_triangleFree`, but the current Clique module has no equivalent infinite extraction. The broad prior Ramsey contribution closed unmerged. [Merged Left to Solve #245894](https://github.com/lefttosolve2/open-math-agents/pull/245894) · [Existing neighborhood theorem](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Combinatorics/SimpleGraph/Clique.html#SimpleGraph.isIndepSet_neighborSet_of_triangleFree) · [Earlier Ramsey PR](https://github.com/leanprover-community/mathlib4/pull/43488)

GitHub Codespaces checked the [standalone Lean audit](ErdosIndependentSetAudit.lean) and built the exact edited `Mathlib/Combinatorics/SimpleGraph/Clique.lean` with warnings treated as errors. Both used Lean 4.37.0-rc2, Lean commit `97c12b4b3a30da846df0acb6ea9bedffa21428ea`, and Mathlib commit `bbe0293c6cf7eabb60e77dc00eca90bfa2983483`. The audit reports `[propext, Classical.choice, Quot.sound]` for `SimpleGraph.exists_infinite_isIndepSet_subset_of_finite_neighborSet`. The submitted module has SHA-256 `107bd63cb0dc56761685955bd5a455a6a8e508530c06a5c5454d276edf07bf5b`. OpenAI Codex assisted with the extraction, replay, and disclosure. [Mathlib PR #47396](https://github.com/leanprover-community/mathlib4/pull/47396) · [Pinned change](https://github.com/ilakkmanoharan/mathlib4/commit/e35c37500f49ac912b91fdf1c218f528bee21150)

Excerpt: the unrelated Beal section is omitted. Original note blob `1b32c8e07c13b1e6f4edc3a31f074b2e6c474b69` in private LemmaPilot #33.
