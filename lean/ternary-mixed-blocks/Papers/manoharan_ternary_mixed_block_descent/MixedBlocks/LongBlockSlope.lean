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
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.FirstContraction
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Follows
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Realizes

/-!
# LongBlockSlope

Collatz research modules extracted from `Papers.manoharan_ternary_mixed_block_descent.MixedBlocks`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_ternary_mixed_block_descent

theorem Internal.long_block_slope {j : ℕ} (hj : 4 ≤ j) : 3 ^ (j + 1) < (4 : ℕ) ^ j := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hj
  clear hj
  induction k with
  | zero => decide
  | succ k ih =>
    change 3 ^ (4 + k + 1 + 1) < 4 ^ (4 + k + 1)
    rw [pow_succ (3 : ℕ) (4 + k + 1), pow_succ (4 : ℕ) (4 + k)]
    calc
      _ < 4 ^ (4 + k) * 3 := Nat.mul_lt_mul_of_pos_right ih (by decide)
      _ ≤ _ := Nat.mul_le_mul_left _ (by decide)

end Papers.manoharan_ternary_mixed_block_descent
