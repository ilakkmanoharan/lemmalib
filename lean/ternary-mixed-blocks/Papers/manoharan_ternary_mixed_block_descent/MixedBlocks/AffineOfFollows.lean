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
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.NumeratorCons
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Offset
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Realizes
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Step

/-!
# AffineOfFollows

Collatz research modules extracted from `Papers.manoharan_ternary_mixed_block_descent.MixedBlocks`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_ternary_mixed_block_descent

/-- Before any contracting step, the iterated endpoint satisfies the exact affine equation. -/
theorem affine_of_follows {w : List Bool} {n : ℕ} (h : Follows w n) :
    3 ^ w.length * step^[w.length] n = 4 ^ w.length * n + offset w := by
  induction w generalizing n with
  | nil => simp [offset]
  | cons b w ih =>
    rcases h with ⟨hb, hw⟩
    rw [Papers.manoharan_ternary_mixed_block_descent.Internal.numerator_cons hb, List.length_cons, pow_succ, iterate_succ_apply]
    calc
      _ = 3 * (3 ^ w.length * step^[w.length] (step n)) := by ring
      _ = _ := congrArg (3 * ·) (ih hw)

end Papers.manoharan_ternary_mixed_block_descent
