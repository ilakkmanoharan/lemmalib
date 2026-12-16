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
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Offset
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.Realizes
public import Papers.manoharan_ternary_mixed_block_descent.MixedBlocks.RealizesIffDvd

/-!
# ExistsUniqueResidue

Collatz research modules extracted from `Papers.manoharan_ternary_mixed_block_descent.MixedBlocks`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

open Function

namespace Papers.manoharan_ternary_mixed_block_descent

/-- Every prescribed expansion word followed by a contraction has one canonical residue. -/
theorem existsUnique_residue (w : List Bool) :
    ∃! r : ℕ, r < 3 ^ (w.length + 1) ∧
      ∀ n, Realizes w n ↔ n ≡ r [MOD 3 ^ (w.length + 1)] := by
  let m := 3 ^ (w.length + 1)
  let _ : NeZero m := ⟨by dsimp [m]; positivity⟩
  have hcop : (4 ^ w.length).Coprime m := by
    exact ((by decide : Nat.Coprime 4 3).pow_left _).pow_right _
  let a := ZMod.unitOfCoprime (4 ^ w.length) hcop
  let z : ZMod m := ↑a⁻¹ * (-↑(offset w))
  have hz (n : ℕ) : Realizes w n ↔ (n : ZMod m) = z := by
    rw [realizes_iff_dvd, ← ZMod.natCast_eq_zero_iff]
    change (↑(4 ^ w.length * n + offset w) : ZMod m) = 0 ↔ _
    rw [Nat.cast_add, Nat.cast_mul, ← ZMod.coe_unitOfCoprime (4 ^ w.length) hcop]
    change (↑a : ZMod m) * (n : ZMod m) + ↑(offset w) = 0 ↔ _
    constructor
    · intro h
      have he : (↑a : ZMod m) * (n : ZMod m) = -↑(offset w) := by
        calc
          _ = (↑a : ZMod m) * (n : ZMod m) + ↑(offset w) - ↑(offset w) := by ring
          _ = _ := by rw [h, zero_sub]
      calc
        (n : ZMod m) = ↑a⁻¹ * ((↑a : ZMod m) * (n : ZMod m)) := by
          rw [← mul_assoc]; simp
        _ = z := by rw [he]
    · intro h
      rw [h]
      change (↑a : ZMod m) * (↑a⁻¹ * (-↑(offset w))) + ↑(offset w) = 0
      rw [← mul_assoc]
      simp
  have hr (n : ℕ) : Realizes w n ↔ n ≡ z.val [MOD m] := by
    rw [hz, ← ZMod.natCast_eq_natCast_iff, ZMod.natCast_zmod_val]
  refine ⟨z.val, ⟨ZMod.val_lt _, hr⟩, ?_⟩
  intro r hr'
  have he := (hr r).1 ((hr'.2 r).2 (Nat.ModEq.refl r))
  have hrlt : r < m := hr'.1
  change r % m = z.val % m at he
  rwa [Nat.mod_eq_of_lt hrlt, Nat.mod_eq_of_lt (ZMod.val_lt z)] at he

end Papers.manoharan_ternary_mixed_block_descent
