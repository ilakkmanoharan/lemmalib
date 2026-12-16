import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas
import BealComponents.Residues.Modulo16.CubicTableMod16

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem cubic_mod16_of_two_mod_four {a : Nat} (ha : a % 4 = 2) :
    a ^ 3 % 16 = 8 := by
  rw [Nat.pow_mod a 3 16]
  exact Internal.cubic_table_mod16 ⟨a % 16, Nat.mod_lt _ (by decide)⟩
    (by change a % 16 % 4 = 2; omega)

end BealResearch
