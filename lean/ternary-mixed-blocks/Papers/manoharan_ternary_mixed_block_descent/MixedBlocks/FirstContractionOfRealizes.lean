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
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.FollowsNonzero
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Realizes

/-!
# FirstContractionOfRealizes

Collatz research modules extracted from `Papers.manoharan_ternary_mixed_block_descent.MixedBlocks`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_ternary_mixed_block_descent

/-- A labeled block realizes the unlabeled first-contraction time given by its length. -/
theorem firstContraction_of_realizes {w : List Bool} {n : ℕ} (h : Realizes w n) :
    FirstContraction w.length n :=
  ⟨fun i => Papers.manoharan_ternary_mixed_block_descent.Internal.follows_nonzero h.1 i.isLt, h.2⟩

end Papers.manoharan_ternary_mixed_block_descent
