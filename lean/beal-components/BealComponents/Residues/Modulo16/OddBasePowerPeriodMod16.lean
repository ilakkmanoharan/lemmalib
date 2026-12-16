import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas
import BealComponents.Residues.Modulo16.FourthMod16

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem odd_base_power_period_mod16 {a n : Nat} (ha : a % 2 = 1) :
    a ^ n % 16 = a ^ (n % 4) % 16 := by
  have hfour : a ^ 4 % 16 = 1 := (fourth_mod16 a).trans ha
  calc
    a ^ n % 16 = ((a ^ 4) ^ (n / 4) * a ^ (n % 4)) % 16 := by
      rw [← Nat.pow_mul, ← Nat.pow_add]
      congr 2
      omega
    _ = a ^ (n % 4) % 16 := by
      rw [Nat.mul_mod, Nat.pow_mod (a ^ 4) (n / 4) 16, hfour]
      simp

end BealResearch
