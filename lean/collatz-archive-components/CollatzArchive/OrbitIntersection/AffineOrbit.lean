import Lean
import CollatzArchive.OrbitIntersection.AffineStep

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L177-L185
-/

namespace CollatzOrbitIntersection

def affineOrbit : Nat → Nat × Nat → Option (Nat × Nat)
  | 0, p => some p
  | k+1, p => do
    let (a,b) ← affineOrbit k p
    if a % 2 = 0 then
      some (affineStep a b)
    else
      none

end CollatzOrbitIntersection
