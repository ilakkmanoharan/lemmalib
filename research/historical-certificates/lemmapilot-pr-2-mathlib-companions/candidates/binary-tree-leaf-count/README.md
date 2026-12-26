# Bounding the leaves of a binary tree

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

The proposed upstream lemma is `BinaryTree.numLeaves_le_two_pow_height`. For any finite `BinaryTree α`, its number of leaves is at most `2 ^ t.height`, where `height` counts edges on the longest root-to-leaf path. The two children have heights bounded by their maximum, so each induction hypothesis contributes at most `2 ^ max left.height right.height`. The lemma uses mathlib's existing tree type and requires no additional imports when inserted in `Mathlib/Data/Tree/Basic.lean`.

`FullExpansion.lean` records the exact full-depth specialization. When every node splits into both children through depth `d`, the resulting tree has height `d` and exactly `2 ^ d` leaves. Its transition may depend on the node's state, so the proof allows adaptive branching. This folder keeps the specialization as supporting evidence for the generic library lemma.

## Exact catalogue evidence

| Declaration at the catalogue pin | Checked statement | Historical kernel axioms |
| --- | --- | --- |
| [`SatBoundary.AdaptiveOrdering.full_expansion_leaves`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatBoundary.lean#L508-L524) | The full expansion of a state-dependent binary transition to depth `d` has `2 ^ d` leaves. | `propext` |
| [`SatCacheFrontier.FullPrefix.frontier_length`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatCacheFrontier.lean#L5-L21) | Every depth-indexed prefix in which both children survive at each split has `2 ^ d` frontier entries. | `Quot.sound`, `propext` |
| [`SatCacheFrontier.frontierCacheLowerBound`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatCacheFrontier.lean#L23-L41) | A full surviving frontier has at least `2 ^ d` probes if distinct positions have non-isomorphic connected residuals, equal cache keys imply the required renaming, and every frontier key occurs in the probe list. | `Classical.choice`, `Quot.sound`, `propext` |

The original catalogue was checked with Lean 4.33.1 at trust level zero. Source axiom reports come from the [pinned declaration inventory](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/verified-results.json). The cache-probe lower bound keeps the explicit survival, separation, soundness, and coverage assumptions above. A lower bound for arbitrary adaptive SAT runs remains open in this research program.

## Verification on upstream mathlib

`Candidate.lean`, `FullExpansion.lean`, and `Audit.lean` compiled in GitHub Codespaces at [mathlib `6111d4cc`](https://github.com/leanprover-community/mathlib4/commit/6111d4cc08ee82f5ff37ea57ea1340cbbdfad446) with Lean 4.37.0-rc2 and `--trust=0`. `git apply --check` accepted `mathlib.patch`, and the complete patched `Mathlib/Data/Tree/Basic.lean` elaborated against that pin in a separate scratch directory. The [kernel axiom output](AXIOMS.txt) records all three declarations. The patch is prepared for contributor review.

## References and upstream fit

- [Parallel SAT Search with GPU Workers, §§2–3](https://sci-layer.vercel.app/articles/parallel-sat-search-with-gpu-workers) describes the full expansion and the distinction between full expansion and adaptive scheduling.
- [Residual Compression in SAT Search and the P versus NP Problem, §5](https://sci-layer.vercel.app/articles/residual-compression-p-versus-np) describes the depth-`d` leaf count for a state-dependent choice rule.
- [LemmaPilot’s P versus NP research, §3 and Appendix D](https://sci-layer.vercel.app/articles/lemmapilot-p-versus-np-research) records the frontier result and its assumptions.
- The existing mathlib file introduces `numLeaves`, `height`, `numLeaves_eq_numNodes_succ`, and `height_le_numNodes`. The adjacent generic upper bound supplies a relationship between the existing size and height measures. The combinatorial bound is elementary. [Pinned mathlib source](https://github.com/leanprover-community/mathlib4/blob/6111d4cc08ee82f5ff37ea57ea1340cbbdfad446/Mathlib/Data/Tree/Basic.lean#L114-L147), [prior rename PR](https://github.com/leanprover-community/mathlib4/pull/39707).

Codex adapted the source results to the mathlib API and drafted the candidate Lean code and supporting notes.
