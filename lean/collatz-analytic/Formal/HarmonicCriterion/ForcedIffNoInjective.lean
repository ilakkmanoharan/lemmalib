import Init
import Formal.HarmonicCriterion.DescentCertificate
import Formal.HarmonicCriterion.ExistsLeastOfExists
import Formal.HarmonicCriterion.ForcedCertificate
import Formal.HarmonicCriterion.InjectiveOrbit
import Formal.HarmonicCriterion.Orbit
import Formal.HarmonicCriterion.OrbitAdd
import Formal.HarmonicCriterion.OrbitPos

/-!
# ForcedIffNoInjective

Collatz research modules extracted from `Formal.HarmonicCriterion`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

namespace CollatzHarmonicCriterion

theorem forced_iff_no_injective (cert : Nat → Nat → Prop) (hsound : DescentCertificate cert) :
    ForcedCertificate cert ↔ ∀ n, 0 < n → ¬ InjectiveOrbit n := by
  constructor
  · intro h n hn hinj
    obtain ⟨m, ⟨t, ht⟩, hlo⟩ :=
      exists_least_of_exists (fun m => ∃ t, orbit n t = m) ⟨n, 0, rfl⟩
    have hm : 0 < m := ht ▸ orbit_pos n hn t
    have hi : InjectiveOrbit m := by
      intro i j hij
      have he : orbit n (i + t) = orbit n (j + t) := by
        simpa only [orbit_add, ht] using hij
      have heq := hinj (i + t) (j + t) he
      omega
    have hmne : m ≠ 1 := by
      intro he
      have hcycle : orbit m 3 = orbit m 0 := by rw [he]; decide
      have hbad := hi 3 0 hcycle
      omega
    have hmin (i : Nat) : m ≤ orbit m i :=
      hlo _ ⟨i + t, by rw [orbit_add, ht]⟩
    obtain ⟨k, hk⟩ := h m (by omega) hi hmin
    obtain ⟨i, _, hd⟩ := hsound m k hm hk (fun a _ b _ he => hi a b he)
    have hlow := hmin i
    omega
  · intro h n hn hi _
    exact False.elim (h n (by omega) hi)

end CollatzHarmonicCriterion
