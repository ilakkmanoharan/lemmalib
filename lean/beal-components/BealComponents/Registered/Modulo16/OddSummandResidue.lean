import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.NumberTheory.FLT.Basic
import BealComponents.Residues.Modulo16.FourthMod16
import BealComponents.Residues.Modulo16.HighEvenBasePowerMod16
import BealComponents.Residues.Modulo16.OddPowerReflectsSquareOneMod16
import BealComponents.Registered.Modulo16.CubicEvenMod16

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H1_R1_H2_R1_H1_R1

theorem Internal.odd_summand_residue {a b w p q : ℕ}
    (ha : a % 2 = 0) (hp : 2 < p) (hb : b % 2 = 1) (hq : q % 2 = 1)
    (hw : w % 2 = 1) (heq : a ^ p + b ^ q = w ^ 4) :
    ((4 ≤ p ∨ a % 4 = 0) ∧ b % 16 = 1) ∨
      (p = 3 ∧ a % 4 = 2 ∧ b % 16 = 9) := by
  have hsum := congrArg (fun n : ℕ => n % 16) heq
  rw [Nat.add_mod, BealResearch.fourth_mod16, hw] at hsum
  by_cases hlarge : 4 ≤ p
  · rw [BealResearch.high_even_base_power_mod16 ha hlarge] at hsum
    exact Or.inl ⟨Or.inl hlarge,
      BealResearch.odd_power_reflects_square_one_mod16 hb hq (Or.inl rfl) (by omega)⟩
  have hp3 : p = 3 := by omega
  rw [hp3, Internal.cubic_even_mod16 ha] at hsum
  by_cases ha2 : a % 4 = 2
  · rw [if_pos ha2] at hsum
    exact Or.inr ⟨hp3, ha2,
      BealResearch.odd_power_reflects_square_one_mod16 hb hq (Or.inr (Or.inr (Or.inl rfl))) (by omega)⟩
  rw [if_neg ha2] at hsum
  exact Or.inl ⟨Or.inr (by omega),
    BealResearch.odd_power_reflects_square_one_mod16 hb hq (Or.inl rfl) (by omega)⟩

end OMA.R_BealConjecture_beal_conjecture_R1_H2_R2_H1_R1_H2_R1_H1_R1
