import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem Internal.odd_exponent_residue_table :
    ∀ (a : Fin 16) (n : Fin 4) (r : Fin 16), n.val % 2 = 1 →
      (r.val = 1 ∨ r.val = 7 ∨ r.val = 9 ∨ r.val = 15) →
      a.val ^ n.val % 16 = r.val → a.val = r.val := by decide

end BealResearch
