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
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.OffsetUpper
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Realizes
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Step

/-!
# ShorterBlockDescends

Collatz research modules extracted from `Papers.manoharan_ternary_mixed_block_descent.MixedBlocks`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_ternary_mixed_block_descent

/-- A positive seed contracts below itself when its first contraction follows at most two
expansions. -/
theorem shorter_block_descends {j n : ℕ} (hj : j ≤ 2) (hn : 0 < n)
    (h : FirstContraction j n) : step^[j + 1] n < n := by
  by_cases hn6 : n < 6
  · have small : ∀ i : Fin 3, ∀ a : Fin 6, 0 < a.val → FirstContraction i.val a.val →
        step^[i.val + 1] a.val < a.val := by decide
    exact small ⟨j, by omega⟩ ⟨n, hn6⟩ hn h
  · obtain ⟨w, hw, hr⟩ := exists_word_of_firstContraction h
    have hupper := Papers.manoharan_ternary_mixed_block_descent.Internal.offset_upper w
    have hvalue := affine_of_realizes hr
    rw [hw] at hupper hvalue
    have hj' : j = 0 ∨ j = 1 ∨ j = 2 := by omega
    rcases hj' with rfl | rfl | rfl <;> norm_num at hupper hvalue ⊢ <;> omega

end Papers.manoharan_ternary_mixed_block_descent
