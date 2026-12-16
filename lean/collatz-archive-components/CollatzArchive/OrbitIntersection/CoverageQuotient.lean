import Lean
import CollatzArchive.OrbitIntersection.CoveredClass

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L643-L649
-/

namespace CollatzOrbitIntersection

set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
theorem coverageQuotient : ∀ q : Fin 128,
      coveredClass (36*q.val+7) ∧ coveredClass (36*q.val+19) ∧
      coveredClass (36*q.val+23) ∧ coveredClass (36*q.val+31) := by
  decide

end CollatzOrbitIntersection
