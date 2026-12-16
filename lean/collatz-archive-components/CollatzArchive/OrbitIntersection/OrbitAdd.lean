import Lean
import CollatzArchive.OrbitIntersection.Step
import CollatzArchive.OrbitIntersection.Orbit

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L62-L66
-/

namespace CollatzOrbitIntersection

theorem orbit_add (i j n : Nat) : orbit (i+j) n = orbit j (orbit i n) := by
  induction j with
  | zero => rfl
  | succ j ih => exact congrArg step ih

end CollatzOrbitIntersection
