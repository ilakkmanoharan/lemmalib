import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem Internal.cubic_table_mod16 :
    ∀ a : Fin 16, a.val % 4 = 2 → a.val ^ 3 % 16 = 8 := by decide

end BealResearch
