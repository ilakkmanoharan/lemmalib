import Lean
import CollatzArchive.OrbitIntersection.Valid
import CollatzArchive.OrbitIntersection.Survivors
import CollatzArchive.OrbitIntersection.DefinitionCertificate

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L637-L642
-/

namespace CollatzOrbitIntersection

def coveredClass (r : Nat) : Prop :=
  r ∉ survivors → valid 4608 r (certificate r)

instance (r : Nat) : Decidable (coveredClass r) :=
  inferInstanceAs (Decidable (_ → _))

end CollatzOrbitIntersection
