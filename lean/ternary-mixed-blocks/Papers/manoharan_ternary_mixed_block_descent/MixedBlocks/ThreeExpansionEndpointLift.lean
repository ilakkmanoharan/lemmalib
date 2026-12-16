/-
Copyright 2026 Ilakkuvaselvi Manoharan.
Licensed under the Apache License, Version 2.0.
Authors: Ilakkuvaselvi Manoharan

Based on Ilakkuvaselvi Manoharan, Exact Descent for Short Mixed Blocks of a
Ternary Collatz-Type Map, version 1, https://doi.org/10.5281/zenodo.25213506.
The source manuscript is licensed CC BY 4.0. OpenAI Codex assisted with formalization.
-/

module

public import Mathlib.Data.Nat.ModEq
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.AffineOfRealizes
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.FirstContraction
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Follows
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Realizes
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Step

/-!
# ThreeExpansionEndpointLift

Collatz research modules extracted from `Papers.manoharan_ternary_mixed_block_descent.MixedBlocks`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_ternary_mixed_block_descent

/-- In an admissible three-expansion residue class, lifting a seed by `81 * t` lifts
its endpoint by `64 * t`. -/
theorem three_expansion_endpoint_lift {w : List Bool} {n m : ℕ} (hw : w.length = 3)
    (hn : Realizes w n) (hm : Realizes w m) (t : ℕ) (h : m = n + 81 * t) :
    step^[4] m = step^[4] n + 64 * t := by
  have hleft := affine_of_realizes hn
  have hright := affine_of_realizes hm
  rw [hw] at hleft hright
  norm_num at hleft hright ⊢
  omega

end Papers.manoharan_ternary_mixed_block_descent
