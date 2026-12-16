import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas
import BealComponents.Residues.Modulo16.FourthMod16
import BealComponents.Residues.Modulo16.OddPowerReflectsSquareOneMod16
import BealComponents.Residues.Modulo16.CubicMod16OfTwoModFour

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem mixed_fourth_cubic_mod16_of_two_mod_four {a b w q : Nat}
    (ha : a % 4 = 2) (hb : b % 2 = 1) (hw : w % 2 = 1) (hq : q % 2 = 1) :
    (a ^ 3 + b ^ q = w ^ 4 → b % 16 = 9) ∧
      (b ^ q + w ^ 4 = a ^ 3 → b % 16 = 7) := by
  have hcube := cubic_mod16_of_two_mod_four ha
  have hfour := (fourth_mod16 w).trans hw
  constructor
  · intro heq
    apply odd_power_reflects_square_one_mod16 hb hq (Or.inr (Or.inr (Or.inl rfl)))
    have h := congrArg (fun n : Nat => n % 16) heq
    rw [Nat.add_mod, hcube, hfour] at h
    omega
  · intro heq
    apply odd_power_reflects_square_one_mod16 hb hq (Or.inr (Or.inl rfl))
    have h := congrArg (fun n : Nat => n % 16) heq
    rw [Nat.add_mod, hcube, hfour] at h
    omega

end BealResearch
