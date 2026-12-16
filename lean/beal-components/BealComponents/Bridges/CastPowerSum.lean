import Init.Data.Nat.Coprime
import Init.Data.Int.Pow

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem Internal.cast_power_sum {a b c x y z : Nat}
    (h : a ^ x + b ^ y = c ^ z) : (a : Int) ^ x + (b : Int) ^ y = (c : Int) ^ z := by
  simpa only [Int.natCast_add, Int.natCast_pow] using
    congrArg (fun n : Nat => (n : Int)) h

end BealResearch
