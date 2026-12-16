import Init
import Formal.HarmonicCriterion.Orbit

/-!
# DescentCertificate

Collatz research modules extracted from `Formal.HarmonicCriterion`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

namespace CollatzHarmonicCriterion

/-- A predicate on a seed and a finite clock supplies an actual smaller iterate. -/
def DescentCertificate (cert : Nat → Nat → Prop) : Prop :=
  ∀ n k, 0 < n → cert n k →
    (∀ i < k, ∀ j < k, orbit n i = orbit n j → i = j) →
    ∃ i ≤ k, orbit n i < n

end CollatzHarmonicCriterion
