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
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Follows
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.LabelOfDvdNumerator
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.NumeratorCons
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Offset
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Realizes
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.RealizesCons

/-!
# RealizesIffDvd

Collatz research modules extracted from `Papers.manoharan_ternary_mixed_block_descent.MixedBlocks`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_ternary_mixed_block_descent

/-- A word followed by the contracting digit is realized exactly on the seeds satisfying the
divisibility test of Section 1. -/
theorem realizes_iff_dvd (w : List Bool) (n : ℕ) :
    Realizes w n ↔ 3 ^ (w.length + 1) ∣ 4 ^ w.length * n + offset w := by
  constructor
  · intro h
    rw [← affine_of_realizes h]
    exact dvd_mul_right _ _
  · induction w generalizing n with
    | nil => simp [Realizes, Follows, offset, Nat.dvd_iff_mod_eq_zero]
    | cons b w ih =>
      intro h
      have hb := Papers.manoharan_ternary_mixed_block_descent.Internal.label_of_dvd_numerator h
      rw [Papers.manoharan_ternary_mixed_block_descent.Internal.numerator_cons hb, List.length_cons, pow_succ, mul_comm (3 ^ (w.length + 1)) 3,
        Nat.mul_dvd_mul_iff_left (by decide : 0 < 3)] at h
      exact Papers.manoharan_ternary_mixed_block_descent.Internal.realizes_cons.mpr ⟨hb, ih _ h⟩

end Papers.manoharan_ternary_mixed_block_descent
