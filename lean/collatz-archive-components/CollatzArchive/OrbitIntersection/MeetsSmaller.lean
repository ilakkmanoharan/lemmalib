import Lean
import CollatzArchive.OrbitIntersection.Orbit

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L89-L91
-/

namespace CollatzOrbitIntersection

def MeetsSmaller (n : Nat) : Prop :=
  ∃ m i j : Nat, 0 < m ∧ m < n ∧ m % 3 ≠ 0 ∧ orbit i n = orbit j m

end CollatzOrbitIntersection
