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

/-!
# ThreeExpansionRows

Collatz research modules extracted from `Papers.manoharan_ternary_mixed_block_descent.MixedBlocks`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_ternary_mixed_block_descent

/-- The eight rows in Section 2 give the word, correction, least seed, and endpoint. -/
@[expose] def threeExpansionRows : List (List Bool × ℕ × ℕ × ℕ) :=
  [([true, true, true], 296, 46, 40), ([true, true, false], 233, 28, 25),
    ([true, false, true], 212, 22, 20), ([true, false, false], 149, 4, 5),
    ([false, true, true], 184, 68, 56), ([false, true, false], 121, 50, 41),
    ([false, false, true], 100, 44, 36), ([false, false, false], 37, 26, 21)]

end Papers.manoharan_ternary_mixed_block_descent
