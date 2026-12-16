import Lean

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L158-L160
-/

namespace CollatzOrbitIntersection

def affineStep (a b : Nat) : Nat × Nat :=
  if b % 2 = 0 then (a/2,b/2) else (3*(a/2),(3*b+1)/2)

end CollatzOrbitIntersection
