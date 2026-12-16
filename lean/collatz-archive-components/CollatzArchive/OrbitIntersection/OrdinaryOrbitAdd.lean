import Lean
import CollatzArchive.OrbitIntersection.Ordinary
import CollatzArchive.OrbitIntersection.OrdinaryOrbit

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L67-L72
-/

namespace CollatzOrbitIntersection

theorem ordinaryOrbit_add (i j n : Nat) :
    ordinaryOrbit (i+j) n = ordinaryOrbit j (ordinaryOrbit i n) := by
  induction j with
  | zero => rfl
  | succ j ih => exact congrArg ordinary ih

end CollatzOrbitIntersection
