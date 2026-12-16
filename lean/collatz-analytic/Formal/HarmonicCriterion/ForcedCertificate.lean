import Init
import Formal.HarmonicCriterion.InjectiveOrbit
import Formal.HarmonicCriterion.Orbit

/-!
# ForcedCertificate

Collatz research modules extracted from `Formal.HarmonicCriterion`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

namespace CollatzHarmonicCriterion

/-- The open premise asks for the certificate only on tails at their minimum. -/
def ForcedCertificate (cert : Nat → Nat → Prop) : Prop :=
  ∀ n, 1 < n → InjectiveOrbit n → (∀ i, n ≤ orbit n i) → ∃ k, cert n k

end CollatzHarmonicCriterion
