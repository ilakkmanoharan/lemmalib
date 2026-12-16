import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem Internal.fourth_mod16_table :
    ∀ a : Fin 16, a.val ^ 4 % 16 = a.val % 2 := by decide

end BealResearch
