import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem Internal.zero_sum31_cubic_quintic :
    ∀ a b : Fin 31, a.val ≠ 0 → (a.val ^ 3 + b.val ^ 5) % 31 = 0 →
      a.val ^ 3 % 31 = 1 ∨ a.val ^ 3 % 31 = 30 := by decide

end BealResearch
