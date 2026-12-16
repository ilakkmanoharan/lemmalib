import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem Internal.residue_sum (m a b x y : Nat) :
    (a ^ x + b ^ y) % m = ((a % m) ^ x + (b % m) ^ y) % m := by
  calc
    (a ^ x + b ^ y) % m = ((a ^ x) % m + (b ^ y) % m) % m :=
      Nat.add_mod _ _ _
    _ = (((a % m) ^ x) % m + ((b % m) ^ y) % m) % m := by
      rw [Nat.pow_mod a x m, Nat.pow_mod b y m]
    _ = ((a % m) ^ x + (b % m) ^ y) % m := (Nat.add_mod _ _ _).symm

end BealResearch
