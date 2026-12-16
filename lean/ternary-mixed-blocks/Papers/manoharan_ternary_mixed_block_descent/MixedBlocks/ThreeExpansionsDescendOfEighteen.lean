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
# ThreeExpansionsDescendOfEighteen

Collatz research modules extracted from `Papers.manoharan_ternary_mixed_block_descent.MixedBlocks`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_ternary_mixed_block_descent

/-- For three expanding steps, the paper's uniform bound already gives descent at seeds at
least 18. -/
theorem three_expansions_descend_of_eighteen {n : ℕ} (hn : 18 ≤ n)
    (h : FirstContraction 3 n) : step^[4] n < n := by
  obtain ⟨w, hw, hr⟩ := exists_word_of_firstContraction h
  have hupper := Papers.manoharan_ternary_mixed_block_descent.Internal.offset_upper w
  have hvalue := affine_of_realizes hr
  rw [hw] at hupper hvalue
  norm_num at hupper hvalue ⊢
  omega

end Papers.manoharan_ternary_mixed_block_descent
