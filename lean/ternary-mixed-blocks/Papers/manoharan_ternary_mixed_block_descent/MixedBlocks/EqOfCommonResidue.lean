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
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Follows
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.FollowsInj
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Realizes

/-!
# EqOfCommonResidue

Collatz research modules extracted from `Papers.manoharan_ternary_mixed_block_descent.MixedBlocks`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_ternary_mixed_block_descent

/-- Words of the same length with a common admissible residue are equal. -/
theorem eq_of_common_residue {u v : List Bool} (hlen : u.length = v.length) {r : ℕ}
    (hu : ∀ n, Realizes u n ↔ n ≡ r [MOD 3 ^ (u.length + 1)])
    (hv : ∀ n, Realizes v n ↔ n ≡ r [MOD 3 ^ (v.length + 1)]) : u = v := by
  exact Papers.manoharan_ternary_mixed_block_descent.Internal.follows_inj ((hu r).2 (Nat.ModEq.refl r)).1 ((hv r).2 (Nat.ModEq.refl r)).1 hlen

end Papers.manoharan_ternary_mixed_block_descent
