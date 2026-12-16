import Lean
import CollatzArchive.OrbitIntersection.Step

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L8-L11
-/

namespace CollatzOrbitIntersection

def orbit : Nat → Nat → Nat
  | 0, n => n
  | k+1, n => step (orbit k n)

end CollatzOrbitIntersection
