import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas
import BealComponents.Residues.ResidueSum
import BealComponents.Residues.Modulo31.NoSum31CubicQuintic

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem signature_3_5_11_mod31 {a b c : Nat} (h : a ^ 3 + b ^ 5 = c ^ 11) :
    c % 31 ≠ 10 ∧ c % 31 ≠ 21 := by
  have hsum := Internal.no_sum31_cubic_quintic ⟨a % 31, Nat.mod_lt _ (by decide)⟩
    ⟨b % 31, Nat.mod_lt _ (by decide)⟩
  change ((a % 31) ^ 3 + (b % 31) ^ 5) % 31 ≠ 12 ∧
    ((a % 31) ^ 3 + (b % 31) ^ 5) % 31 ≠ 19 at hsum
  rw [← Internal.residue_sum, h, Nat.pow_mod c 11 31] at hsum
  constructor
  · intro hc
    rw [hc] at hsum
    exact hsum.2 rfl
  · intro hc
    rw [hc] at hsum
    exact hsum.1 rfl

end BealResearch
