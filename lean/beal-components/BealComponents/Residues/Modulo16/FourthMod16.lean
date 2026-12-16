import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas
import BealComponents.Residues.Modulo16.FourthMod16Table

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem fourth_mod16 (a : Nat) : a ^ 4 % 16 = a % 2 := by
  rw [Nat.pow_mod a 4 16]
  have h := Internal.fourth_mod16_table ⟨a % 16, Nat.mod_lt _ (by decide)⟩
  change (a % 16) ^ 4 % 16 = a % 16 % 2 at h
  omega

end BealResearch
