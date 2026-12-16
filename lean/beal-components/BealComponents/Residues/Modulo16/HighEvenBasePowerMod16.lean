import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas
import BealComponents.Residues.Modulo16.FourthMod16

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem high_even_base_power_mod16 {a n : Nat} (ha : a % 2 = 0) (hn : 4 ≤ n) :
    a ^ n % 16 = 0 := by
  have hfour : a ^ 4 % 16 = 0 := (fourth_mod16 a).trans ha
  have hn' : n = 4 + (n - 4) := by omega
  calc
    a ^ n % 16 = (a ^ 4 * a ^ (n - 4)) % 16 := by rw [← Nat.pow_add, ← hn']
    _ = 0 := by rw [Nat.mul_mod, hfour]; simp

end BealResearch
