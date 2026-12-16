import Lean
import CollatzArchive.OrbitIntersection.AffineOrbit
import CollatzArchive.OrbitIntersection.Certificate

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L211-L219
-/

namespace CollatzOrbitIntersection

def valid (modulus r : Nat) (c : Certificate) : Prop :=
  c.slope ≤ modulus ∧ 0 < c.offset ∧ c.offset < r ∧
    c.slope % 3 = 0 ∧ c.offset % 3 ≠ 0 ∧
    affineOrbit c.forward (modulus,r) = affineOrbit c.backward (c.slope,c.offset) ∧
    affineOrbit c.forward (modulus,r) ≠ none

instance (modulus r : Nat) (c : Certificate) : Decidable (valid modulus r c) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _))

end CollatzOrbitIntersection
