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
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Follows
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.FourPowModThree
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Label
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Offset
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Realizes

/-!
# LabelOfDvdNumerator

Collatz research modules extracted from `Papers.manoharan_ternary_mixed_block_descent.MixedBlocks`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_ternary_mixed_block_descent

theorem Internal.label_of_dvd_numerator {b : Bool} {w : List Bool} {n : ℕ}
    (h : 3 ^ ((b :: w).length + 1) ∣ 4 ^ (b :: w).length * n + offset (b :: w)) :
    n % 3 = label b := by
  have hp : 3 ∣ (3 : ℕ) ^ ((b :: w).length + 1) := by
    rw [pow_succ]; exact dvd_mul_left 3 _
  have hmod := Nat.dvd_iff_mod_eq_zero.mp (hp.trans h)
  rw [offset] at hmod
  rw [Nat.add_mod, Nat.add_mod (4 ^ w.length * correction b),
    Nat.mul_mod (4 ^ (b :: w).length) n, Nat.mul_mod (4 ^ w.length) (correction b),
    Papers.manoharan_ternary_mixed_block_descent.Internal.four_pow_mod_three, Papers.manoharan_ternary_mixed_block_descent.Internal.four_pow_mod_three] at hmod
  have hz : (3 * offset w) % 3 = 0 := by omega
  cases b <;> simp [correction, label, hz] at hmod ⊢ <;> omega

end Papers.manoharan_ternary_mixed_block_descent
