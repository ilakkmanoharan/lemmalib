import Init
import Formal.HarmonicCriterion.Orbit

/-!
# OrbitAdd

Collatz research modules extracted from `Formal.HarmonicCriterion`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

namespace CollatzHarmonicCriterion

theorem orbit_add (n i j : Nat) : orbit n (i + j) = orbit (orbit n j) i := by
  induction i with
  | zero => rw [Nat.zero_add]; rfl
  | succ i ih => rw [Nat.succ_add]; simp only [orbit, ih]

end CollatzHarmonicCriterion
