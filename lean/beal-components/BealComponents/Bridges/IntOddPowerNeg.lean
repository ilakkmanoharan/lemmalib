import Init.Data.Nat.Coprime
import Init.Data.Int.Pow

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem Internal.int_odd_power_neg (a : Int) {n : Nat} (hn : n % 2 = 1) :
    (-a) ^ n = -(a ^ n) := by
  rw [Int.neg_pow, hn]
  simp

end BealResearch
