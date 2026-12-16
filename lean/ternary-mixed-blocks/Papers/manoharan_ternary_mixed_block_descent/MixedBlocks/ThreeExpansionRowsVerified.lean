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
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Offset
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Realizes
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Step
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.ThreeExpansionRows

/-!
# ThreeExpansionRowsVerified

Collatz research modules extracted from `Papers.manoharan_ternary_mixed_block_descent.MixedBlocks`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_ternary_mixed_block_descent

/-- Each tabulated seed is the positive representative below 81, realizes its displayed
word and has the specified offset and four-step endpoint. -/
theorem three_expansion_rows_verified : ∀ i : Fin threeExpansionRows.length,
    let (w, b, r, t) := threeExpansionRows[i]
    w.length = 3 ∧ offset w = b ∧ 0 < r ∧ r < 81 ∧ Realizes w r ∧ step^[4] r = t := by
  decide

end Papers.manoharan_ternary_mixed_block_descent
