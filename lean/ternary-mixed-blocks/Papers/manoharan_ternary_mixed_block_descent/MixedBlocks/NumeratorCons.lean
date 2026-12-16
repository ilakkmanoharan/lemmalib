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
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.ExpandingStep
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Follows
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Label
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Offset
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Realizes
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Step

/-!
# NumeratorCons

Collatz research modules extracted from `Papers.manoharan_ternary_mixed_block_descent.MixedBlocks`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_ternary_mixed_block_descent

theorem Internal.numerator_cons {b : Bool} {w : List Bool} {n : ℕ} (h : n % 3 = label b) :
    4 ^ (b :: w).length * n + offset (b :: w) = 3 * (4 ^ w.length * step n + offset w) := by
  rw [List.length_cons, pow_succ, offset]
  calc
    _ = 4 ^ w.length * (4 * n + correction b) + 3 * offset w := by ring
    _ = _ := by rw [← Papers.manoharan_ternary_mixed_block_descent.Internal.expanding_step h]; ring

end Papers.manoharan_ternary_mixed_block_descent
