import Lean
import CollatzArchive.OrbitIntersection.Step

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L17-L21
-/

namespace CollatzOrbitIntersection

theorem even_affine (x b : Nat) :
    step (2*x+2*b) = x+b := by
  unfold step
  split <;> omega

end CollatzOrbitIntersection
