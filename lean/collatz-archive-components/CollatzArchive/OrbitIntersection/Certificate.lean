import Lean

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L205-L210
-/

namespace CollatzOrbitIntersection

structure Certificate where
  forward : Nat
  backward : Nat
  slope : Nat
  offset : Nat

end CollatzOrbitIntersection
