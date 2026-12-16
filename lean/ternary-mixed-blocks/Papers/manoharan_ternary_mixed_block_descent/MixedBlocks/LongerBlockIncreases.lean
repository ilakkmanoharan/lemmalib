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
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.ExistsWordOfFirstContraction
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.FirstContraction
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Follows
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.LongBlockSlope
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Offset
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Realizes
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Step

/-!
# LongerBlockIncreases

Collatz research modules extracted from `Papers.manoharan_ternary_mixed_block_descent.MixedBlocks`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_ternary_mixed_block_descent

/-- A positive seed increases across a first-contraction block with at least four expansions. -/
theorem longer_block_increases {j n : ℕ} (hj : 4 ≤ j) (hn : 0 < n)
    (h : FirstContraction j n) : n < step^[j + 1] n := by
  obtain ⟨w, hw, hr⟩ := exists_word_of_firstContraction h
  have hvalue := affine_of_realizes hr
  rw [hw] at hvalue
  have hmul : 3 ^ (j + 1) * n < 3 ^ (j + 1) * step^[j + 1] n := by
    calc
      _ < 4 ^ j * n := Nat.mul_lt_mul_of_pos_right (Papers.manoharan_ternary_mixed_block_descent.Internal.long_block_slope hj) hn
      _ ≤ 4 ^ j * n + offset w := Nat.le_add_right _ _
      _ = _ := hvalue.symm
  exact Nat.lt_of_mul_lt_mul_left hmul

end Papers.manoharan_ternary_mixed_block_descent
