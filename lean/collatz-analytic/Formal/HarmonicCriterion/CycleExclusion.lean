import Init
import Formal.HarmonicCriterion.Orbit

/-!
# CycleExclusion

Collatz research modules extracted from `Formal.HarmonicCriterion`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

namespace CollatzHarmonicCriterion

def CycleExclusion : Prop :=
  ∀ n k, 0 < n → 0 < k → orbit n k = n → n = 1 ∨ n = 2 ∨ n = 4

end CollatzHarmonicCriterion
