import Init.Data.Nat.Coprime
import Init.Data.Fin.Lemmas

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
theorem Internal.odd_pair_mod16_table :
    ∀ (a b : Fin 16) (p q : Fin 4),
      a.val % 2 = 1 → b.val % 2 = 1 → p.val % 2 = 1 → q.val % 2 = 1 →
      ((a.val ^ p.val + b.val ^ q.val) % 16 = 0 →
        b.val = (16 - a.val ^ (p.val * q.val) % 16) % 16) ∧
      ((a.val ^ p.val) % 16 = (b.val ^ q.val) % 16 →
        b.val = a.val ^ (p.val * q.val) % 16) := by decide

end BealResearch
