import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

def HasPrimitiveUnitResidueWitness (x y z : Nat) : Prop :=
  ∃ a b c : Nat, 1 < a ∧ 1 < b ∧ 1 < c ∧
    a.Coprime b ∧ a.Coprime c ∧ b.Coprime c ∧ (a * b * c).Coprime (31 * 67) ∧
    (a ^ x + b ^ y) % (16 * 31 * 67) = (c ^ z) % (16 * 31 * 67) ∧
    a ^ x + b ^ y ≠ c ^ z

end BealResearch
