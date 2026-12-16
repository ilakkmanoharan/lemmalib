import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas
import BealComponents.Residues.Modulo16.OddPowerReflectsSquareOneMod16

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem odd_power_reflects_unit_sign_mod16 {a n : Nat}
    (ha : a % 2 = 1) (hn : n % 2 = 1) :
    (a ^ n % 16 = 1 → a % 16 = 1) ∧ (a ^ n % 16 = 15 → a % 16 = 15) :=
  ⟨odd_power_reflects_square_one_mod16 ha hn (Or.inl rfl),
    odd_power_reflects_square_one_mod16 ha hn (Or.inr (Or.inr (Or.inr rfl)))⟩

end BealResearch
