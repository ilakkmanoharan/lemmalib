import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas
import BealComponents.Residues.ResidueSum
import BealComponents.Residues.NonzeroResidueOfCoprime
import BealComponents.Residues.Modulo31.ZeroSum31QuinticEleventh

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem signature_5_11_3_quintic_residue_of_mod31_zero {a b c : Nat}
    (h : a ^ 5 + b ^ 11 = c ^ 3) (hac : a.Coprime c) (hc : c % 31 = 0) :
    let r := a ^ 5 % 31
    r = 1 ∨ r = 5 ∨ r = 6 ∨ r = 25 ∨ r = 26 ∨ r = 30 := by
  have hsum : ((a % 31) ^ 5 + (b % 31) ^ 11) % 31 = 0 := by
    rw [← Internal.residue_sum, h, Nat.pow_mod c 3 31, hc] <;> decide
  have hr := Internal.zero_sum31_quintic_eleventh
    ⟨a % 31, Nat.mod_lt _ (by decide)⟩ ⟨b % 31, Nat.mod_lt _ (by decide)⟩
    (Internal.nonzero_residue_of_coprime (by decide) hac hc) hsum
  dsimp only
  rw [Nat.pow_mod a 5 31]
  exact hr

end BealResearch
