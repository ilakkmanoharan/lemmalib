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
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Correction
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.FirstContraction
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Follows
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Offset
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Realizes

/-!
# OffsetUpper

Collatz research modules extracted from `Papers.manoharan_ternary_mixed_block_descent.MixedBlocks`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_ternary_mixed_block_descent

theorem Internal.offset_upper (w : List Bool) : offset w + 8 * 3 ^ w.length ≤ 8 * 4 ^ w.length := by
  induction w with
  | nil => decide
  | cons b w ih =>
    have hc : correction b ≤ 8 := by cases b <;> decide
    rw [offset, List.length_cons, pow_succ, pow_succ]
    calc
      _ = 4 ^ w.length * correction b + 3 * (offset w + 8 * 3 ^ w.length) := by ring
      _ ≤ 4 ^ w.length * 8 + 3 * (8 * 4 ^ w.length) := by
        exact Nat.add_le_add (Nat.mul_le_mul_left _ hc) (Nat.mul_le_mul_left _ ih)
      _ = _ := by ring

end Papers.manoharan_ternary_mixed_block_descent
