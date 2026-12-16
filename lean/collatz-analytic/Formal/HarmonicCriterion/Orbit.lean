import Init
import Formal.HarmonicCriterion.Ordinary

/-!
# Orbit

Collatz research modules extracted from `Formal.HarmonicCriterion`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

namespace CollatzHarmonicCriterion

def orbit : Nat → Nat → Nat
  | n, 0 => n
  | n, i + 1 => ordinary (orbit n i)

end CollatzHarmonicCriterion
