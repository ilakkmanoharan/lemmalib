import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas
import BealComponents.Residues.ResidueSum
import BealComponents.Residues.NonzeroResidueOfCoprime
import BealComponents.Residues.Modulo31.ZeroSum31CubicQuintic

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem signature_3_5_11_cubic_residue_of_mod31_zero {a b c : Nat}
    (h : a ^ 3 + b ^ 5 = c ^ 11) (hac : a.Coprime c) (hc : c % 31 = 0) :
    a ^ 3 % 31 = 1 ∨ a ^ 3 % 31 = 30 := by
  have hsum : ((a % 31) ^ 3 + (b % 31) ^ 5) % 31 = 0 := by
    rw [← Internal.residue_sum, h, Nat.pow_mod c 11 31, hc] <;> decide
  have hr := Internal.zero_sum31_cubic_quintic
    ⟨a % 31, Nat.mod_lt _ (by decide)⟩ ⟨b % 31, Nat.mod_lt _ (by decide)⟩
    (Internal.nonzero_residue_of_coprime (by decide) hac hc) hsum
  rw [Nat.pow_mod a 3 31]
  exact hr

end BealResearch
