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
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Label
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Realizes
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.RealizesCons
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Step

/-!
# ExistsWordOfFirstContraction

Collatz research modules extracted from `Papers.manoharan_ternary_mixed_block_descent.MixedBlocks`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_ternary_mixed_block_descent

/-- Every first-contraction block has an expanding label word of the prescribed length. -/
theorem exists_word_of_firstContraction {j n : ℕ} (h : FirstContraction j n) :
    ∃ w : List Bool, w.length = j ∧ Realizes w n := by
  induction j generalizing n with
  | zero => exact ⟨[], rfl, trivial, h.2⟩
  | succ j ih =>
    have hn := h.1 ⟨0, Nat.succ_pos j⟩
    change n % 3 ≠ 0 at hn
    have ht : FirstContraction j (step n) := by
      constructor
      · intro i
        have hi := h.1 ⟨i.val + 1, Nat.succ_lt_succ i.isLt⟩
        simpa only [iterate_succ_apply] using hi
      · simpa only [iterate_succ_apply] using h.2
    obtain ⟨w, hw, hr⟩ := ih ht
    let b : Bool := decide (n % 3 = 1)
    have hb : n % 3 = label b := by
      by_cases h1 : n % 3 = 1
      · simp [b, label, h1]
      · have h2 : n % 3 = 2 := by omega
        simp [b, label, h2]
    exact ⟨b :: w, by simp [hw], Papers.manoharan_ternary_mixed_block_descent.Internal.realizes_cons.mpr ⟨hb, hr⟩⟩

end Papers.manoharan_ternary_mixed_block_descent
