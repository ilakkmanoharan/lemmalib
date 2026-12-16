import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem Internal.zero_sum31_quintic_eleventh :
    ∀ a b : Fin 31, a.val ≠ 0 → (a.val ^ 5 + b.val ^ 11) % 31 = 0 →
      let r := a.val ^ 5 % 31
      r = 1 ∨ r = 5 ∨ r = 6 ∨ r = 25 ∨ r = 26 ∨ r = 30 := by decide

end BealResearch
