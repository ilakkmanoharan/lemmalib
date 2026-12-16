import Init
import Formal.HarmonicCriterion.Orbit

/-!
# InjectiveOrbit

Collatz research modules extracted from `Formal.HarmonicCriterion`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

namespace CollatzHarmonicCriterion

def InjectiveOrbit (n : Nat) : Prop :=
  ∀ i j : Nat, orbit n i = orbit n j → i = j

end CollatzHarmonicCriterion
