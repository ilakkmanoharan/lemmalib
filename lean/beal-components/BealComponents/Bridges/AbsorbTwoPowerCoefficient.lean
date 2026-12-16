import Init.Data.Nat.Coprime
import Init.Data.Int.Pow

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem absorb_two_power_coefficient (a b n r : Nat) :
    a ^ n + 2 ^ (n + r) * b ^ n = a ^ n + 2 ^ r * (2 * b) ^ n := by
  rw [Nat.pow_add, Nat.mul_pow, ← Nat.mul_assoc, Nat.mul_comm (2 ^ n) (2 ^ r)]

end BealResearch
