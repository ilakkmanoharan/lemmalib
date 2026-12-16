import Init
import Formal.HarmonicCriterion.CycleExclusion
import Formal.HarmonicCriterion.DescentCertificate
import Formal.HarmonicCriterion.ForcedCertificate
import Formal.HarmonicCriterion.ForcedIffNoInjective
import Formal.HarmonicCriterion.Orbit
import Formal.HarmonicCriterion.OrbitAdd
import Formal.HarmonicCriterion.OrbitPos

/-!
# CollatzOfCertificate

Collatz research modules extracted from `Formal.HarmonicCriterion`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

namespace CollatzHarmonicCriterion

theorem collatz_of_certificate (cert : Nat → Nat → Prop) (hsound : DescentCertificate cert)
    (hcert : ForcedCertificate cert) (hcycles : CycleExclusion) :
    ∀ n, 0 < n → ∃ t, orbit n t = 1 := by
  intro n hn
  have hrepeat : ∃ a b, a < b ∧ orbit n a = orbit n b := by
    by_cases h : ∃ a b, a < b ∧ orbit n a = orbit n b
    · exact h
    · apply False.elim ((forced_iff_no_injective cert hsound).mp hcert n hn ?_)
      intro i j hij
      by_cases hlt : i < j
      · exact False.elim (h ⟨i, j, hlt, hij⟩)
      by_cases hgt : j < i
      · exact False.elim (h ⟨j, i, hgt, hij.symm⟩)
      omega
  obtain ⟨a, b, hab, heq⟩ := hrepeat
  have hperiod : orbit (orbit n a) (b - a) = orbit n a := by
    rw [← orbit_add, show b - a + a = b by omega, heq]
  rcases hcycles (orbit n a) (b - a) (orbit_pos n hn a) (by omega) hperiod with h | h | h
  · exact ⟨a, h⟩
  · refine ⟨1 + a, ?_⟩
    rw [orbit_add, h]
    decide
  · refine ⟨2 + a, ?_⟩
    rw [orbit_add, h]
    decide

end CollatzHarmonicCriterion
