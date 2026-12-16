import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas
import BealComponents.Residues.ResidueSum
import BealComponents.Residues.Modulo67.NoSum67CubicEleventh

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem signature_3_11_5_mod67 {a b c : Nat} (h : a ^ 3 + b ^ 11 = c ^ 5) :
    ¬ (c % 67 = 4 ∨ c % 67 = 11 ∨ c % 67 = 21 ∨ c % 67 = 46 ∨
      c % 67 = 56 ∨ c % 67 = 63) := by
  have hsum := Internal.no_sum67_cubic_eleventh ⟨a % 67, Nat.mod_lt _ (by decide)⟩
    ⟨b % 67, Nat.mod_lt _ (by decide)⟩
  dsimp only at hsum
  rw [← Internal.residue_sum, h, Nat.pow_mod c 5 67] at hsum
  rintro (hc | hc | hc | hc | hc | hc) <;> rw [hc] at hsum <;> exact hsum (by decide)

end BealResearch
