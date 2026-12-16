import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas
import BealComponents.Residues.Modulo16.FourthMod16
import BealComponents.Residues.Modulo16.HighEvenBasePowerMod16
import BealComponents.Residues.Modulo16.OddPowerReflectsUnitSignMod16

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem fourth_right_odd_base_mod16_of_left_even
    {a b w p q : Nat} (ha : a % 2 = 0) (hp : 4 ≤ p)
    (hb : b % 2 = 1) (hq : q % 2 = 1) (hw : w % 2 = 1)
    (heq : a ^ p + b ^ q = w ^ 4) : b % 16 = 1 := by
  apply (odd_power_reflects_unit_sign_mod16 hb hq).1
  have h := congrArg (fun n : Nat => n % 16) heq
  rw [Nat.add_mod, high_even_base_power_mod16 ha hp, fourth_mod16, hw] at h
  simpa using h

end BealResearch
