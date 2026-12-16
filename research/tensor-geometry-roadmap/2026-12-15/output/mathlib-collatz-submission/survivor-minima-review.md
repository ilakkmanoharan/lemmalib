# Least elements of directed intersections

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

## Statement and source

`isLeast_iInter_iff_of_directed` works in any partial order. Suppose each set `S i` has least element `m i` and the family is downward directed under inclusion. Then a chosen `m i₀` is least in the intersection exactly when `m j ≤ m i₀` for every `j`.

To prove the reverse implication, pick a member `S j` contained in both `S i₀` and `S i`. Its least element is at least `m i₀` because it lies in `S i₀`, and it is at most `m i₀` by the assumed bound. The two least elements agree, so `m i₀` lies in `S i`. This gives a point in the intersection, and its minimality follows from its minimality in `S i₀`. Mathlib generates the dual greatest-element statement.

The [companion audit](SurvivorMinimaAudit.lean) recovers `TensorGeometryRoadmap.least_stable_iff_common`. For nested sets of naturals, their minima stabilize exactly when there is a common member. The new lemma shows that a stabilized minimum belongs to the intersection. The reverse direction uses Mathlib’s existing `converges_of_monotone_of_bounded`, since any common member bounds the minima. The problem of excluding these common survivors in the Collatz applications remains open. [Pinned original Lean source](https://github.com/ilakkmanoharan/open-math-agents/blob/29474376dda155ded3d9245fa5822212b6aa12b6/research/tensor-geometry-descent-foundations/Descent.lean#L96) · [Original foundations PR](https://github.com/ilakkmanoharan/open-math-agents/pull/8) · [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees)

## Verification

GitHub Codespaces built the [16-line patch](survivor-minima.patch) with `lake build Mathlib.Order.Bounds.Basic` on Mathlib `28abb374316851c5ad0d846fde4dd78a8d818faf` and Lean `4.37.0-rc2`. The patch adds no imports. The exact natural-number specialization passed with implicit binders disabled and warnings treated as errors. `git diff --check` passed. The patched module blob is `2f57294773b9baa9ff4c668d46f012277111cbb0`.

```text
'isLeast_iInter_iff_of_directed' does not depend on any axioms
'isGreatest_iInter_iff_of_directed' does not depend on any axioms
'recover_least_stable_iff_common' depends on axioms: [propext, Classical.choice, Quot.sound]
```

OpenAI Codex checked existing Mathlib APIs, wrote the general statement and the exact specialization audit, and ran the Codespaces checks.
