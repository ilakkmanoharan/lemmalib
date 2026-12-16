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
theorem Internal.no_sum67_cubic_eleventh :
    ∀ a b : Fin 67, let r := (a.val ^ 3 + b.val ^ 11) % 67
      ¬ (r = 17 ∨ r = 18 ∨ r = 19 ∨ r = 48 ∨ r = 49 ∨ r = 50) := by decide

end BealResearch
