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
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Label
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Step

/-!
# Follows

Collatz research modules extracted from `Papers.manoharan_ternary_mixed_block_descent.MixedBlocks`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_ternary_mixed_block_descent

/-- The first `w.length` steps follow the expanding labels in `w`. -/
@[expose] def Follows : List Bool → ℕ → Prop
  | [], _ => True
  | b :: w, n => n % 3 = label b ∧ Follows w (step n)

instance (w : List Bool) (n : ℕ) : Decidable (Follows w n) := by
  induction w generalizing n with
  | nil => exact isTrue trivial
  | cons b w ih =>
    letI : Decidable (Follows w (step n)) := ih (step n)
    change Decidable (n % 3 = label b ∧ Follows w (step n))
    infer_instance

end Papers.manoharan_ternary_mixed_block_descent
