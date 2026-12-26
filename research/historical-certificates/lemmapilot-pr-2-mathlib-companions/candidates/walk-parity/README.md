# Parity of incident edge occurrences along a walk

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

For any walk `p : G.Walk u v` in a simple graph and any vertex `x`, the number of edge occurrences incident to `x` is even exactly when `u ≠ v → x ≠ u ∧ x ≠ v`. A walk may revisit a vertex or traverse the same edge several times. The proof inducts on the walk. Prepending a single edge flips endpoint parity at its two distinct ends. The result extends Mathlib’s trail lemma. [Upstream trail lemma](https://github.com/leanprover-community/mathlib4/blob/6111d4cc08ee82f5ff37ea57ea1340cbbdfad446/Mathlib/Combinatorics/SimpleGraph/Trails.lean#L54)

The catalogue records this parity identity as `SatTseitinGirth.walk_boundary` and its closed-walk consequence as `SatTseitinGirth.closed_walk_even`. The specialization converts a vertex list into a walk in the complete simple graph. Stationary steps contribute two equal endpoint bits, so the conversion omits them and preserves parity. The audit then recovers both exact catalogue statements using the proposed Mathlib lemma. [Pinned Lean source](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinGirth.lean) · [High Girth and Cache Collisions in Tseitin Search](https://sci-layer.vercel.app/articles/high-girth-tseitin-cache)

The catalogue's general bound for exponential cache growth under all adaptive splitting policies remains open. The walk parity result concerns the parity of edge occurrences along a single walk.

[Mathlib patch](walk-parity.patch) · [Exact-source specialization and axiom audit](WalkParityAudit.lean)

## Codespaces verification

`git apply --check` and `git diff --check` passed on Mathlib `6111d4cc08ee82f5ff37ea57ea1340cbbdfad446`. The targeted `lake build Mathlib.Combinatorics.SimpleGraph.Trails` passed without warnings on Lean `4.37.0-rc2` (`97c12b4b3a30da846df0acb6ea9bedffa21428ea`). The pinned SAT modules were compiled under the same Lean release with `--trust=0`. The audit imported the patched Mathlib module and the original SAT module and passed with `--trust=0 -j 1`.

| Declaration | Lean kernel dependencies |
| --- | --- |
| `SimpleGraph.Walk.even_countP_edges_iff` | `propext`, `Classical.choice`, `Quot.sound` |
| `SatTseitinGirth.walk_boundary` | None |
| `SatTseitinGirth.closed_walk_even` | `propext` |
| `SatWalkParityAudit.walk_boundary_from_mathlib` | `propext`, `Classical.choice`, `Quot.sound` |
| `SatWalkParityAudit.closed_walk_even_from_mathlib` | `propext`, `Classical.choice`, `Quot.sound` |

To reproduce in Codespaces, set `sat_source` to the absolute path of `research/pnp-resolution-replay/` in the pinned evidence repository and `candidate` to the absolute path of this directory. Run from the pinned Mathlib checkout after setting both variables.

```bash
git apply --check "$candidate/walk-parity.patch"
git apply "$candidate/walk-parity.patch"
git diff --check
lake build Mathlib.Combinatorics.SimpleGraph.Trails

sat_olean_dir=$(mktemp -d)
for module in SatResolutionCache SatResolutionDag SatResolutionSlice \
    SatResolutionPigeonhole SatResolutionCritical SatResolutionRestriction \
    SatNeuralCache SatRenamingCache SatAdaptiveCache SatCacheFrontier \
    SatTseitinCache SatTseitinGirth; do
  LEAN_PATH="$sat_olean_dir" lean --trust=0 -j 1 --root="$sat_source" \
    -o "$sat_olean_dir/$module.olean" "$sat_source/$module.lean" || exit
done
export sat_olean_dir candidate
lake env sh -c 'LEAN_PATH="$sat_olean_dir:$LEAN_PATH" lean --trust=0 -j 1 \
  "$candidate/WalkParityAudit.lean"'
```

OpenAI Codex adapted the existing Mathlib proof, prepared the specialization, and drafted this note. The research byline credits the source catalogue. The existing Mathlib file credits Kyle Miller and Snir Broshi.
