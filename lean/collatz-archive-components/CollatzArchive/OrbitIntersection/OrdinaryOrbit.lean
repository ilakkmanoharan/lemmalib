import Lean
import CollatzArchive.OrbitIntersection.Ordinary

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L58-L61
-/

namespace CollatzOrbitIntersection

def ordinaryOrbit : Nat → Nat → Nat
  | 0, n => n
  | k+1, n => ordinary (ordinaryOrbit k n)

end CollatzOrbitIntersection
