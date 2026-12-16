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
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Step
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.ThreeExpansionsDescendOfEighteen

/-!
# ThreeExpansionsDescendIff

Collatz research modules extracted from `Papers.manoharan_ternary_mixed_block_descent.MixedBlocks`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_ternary_mixed_block_descent

/-- A block with exactly three expansions descends precisely when its seed differs from 4. -/
theorem three_expansions_descend_iff {n : ℕ} (h : FirstContraction 3 n) :
    step^[4] n < n ↔ n ≠ 4 := by
  by_cases hn : 18 ≤ n
  · exact ⟨fun _ => by omega, fun _ => three_expansions_descend_of_eighteen hn h⟩
  · have small : ∀ a : Fin 18, FirstContraction 3 a.val → (step^[4] a.val < a.val ↔ a.val ≠ 4) :=
      by decide
    exact small ⟨n, by omega⟩ h

end Papers.manoharan_ternary_mixed_block_descent
