import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.NumberTheory.FLT.Basic
import BealComponents.Arithmetic.AdmissibleGtTwo
import BealComponents.Arithmetic.ExistsAdmissibleDvd
import BealComponents.Arithmetic.CommonPrimeIffGcdGtOne
import BealComponents.SignatureAssembly.NormalizedBeal
import FormalConjectures.Wikipedia.BealConjecture

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem normalized_beal_iff : NormalizedBeal ↔ BealConjecture.bealConjecture := by
  constructor
  · intro h a b c x y z ha hb hc hx hy hz heq
    obtain ⟨dx, hdx, i, rfl⟩ := exists_admissible_dvd x hx
    obtain ⟨dy, hdy, j, rfl⟩ := exists_admissible_dvd y hy
    obtain ⟨dz, hdz, k, rfl⟩ := exists_admissible_dvd z hz
    have heq' : (a ^ i) ^ dx + (b ^ j) ^ dy = (c ^ k) ^ dz := by
      simpa only [← pow_mul, Nat.mul_comm i dx, Nat.mul_comm j dy, Nat.mul_comm k dz]
        using heq
    let g := Finset.gcd {a ^ i, b ^ j, c ^ k} id
    have hg : 1 < g :=
      h (pow_ne_zero _ ha) (pow_ne_zero _ hb) (pow_ne_zero _ hc) hdx hdy hdz heq'
    have hp := Nat.minFac_prime (n := g) (by omega)
    have hpg := Nat.minFac_dvd g
    have hga : g ∣ a ^ i := Finset.gcd_dvd (by simp)
    have hpa : g.minFac ∣ a := hp.dvd_of_dvd_pow (dvd_trans hpg hga)
    have hgb : g ∣ b ^ j := Finset.gcd_dvd (by simp)
    have hpb : g.minFac ∣ b := hp.dvd_of_dvd_pow (dvd_trans hpg hgb)
    have hgc : g ∣ c ^ k := Finset.gcd_dvd (by simp)
    have hpc : g.minFac ∣ c := hp.dvd_of_dvd_pow (dvd_trans hpg hgc)
    exact (common_prime_iff_gcd_gt_one ha).mp ⟨g.minFac, hp, hpa, hpb, hpc⟩
  · intro h a b c x y z ha hb hc hx hy hz heq
    exact h ha hb hc (admissible_gt_two hx) (admissible_gt_two hy)
      (admissible_gt_two hz) heq

end BealResearch
