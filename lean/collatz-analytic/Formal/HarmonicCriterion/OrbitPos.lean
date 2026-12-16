import Init
import Formal.HarmonicCriterion.Orbit
import Formal.HarmonicCriterion.Ordinary

/-!
# OrbitPos

Collatz research modules extracted from `Formal.HarmonicCriterion`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

namespace CollatzHarmonicCriterion

theorem orbit_pos (n : Nat) (hn : 0 < n) (i : Nat) : 0 < orbit n i := by
  induction i with
  | zero => exact hn
  | succ i ih =>
    change 0 < ordinary (orbit n i)
    unfold ordinary
    split <;> omega

end CollatzHarmonicCriterion
