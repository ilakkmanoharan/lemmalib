import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.NumberTheory.FLT.Basic
import BealComponents.Arithmetic.PrimeDvdAllOfDvdLeftPair
import BealComponents.Arithmetic.PrimeDvdAllOfDvdOuterPair
import BealComponents.Arithmetic.CommonPrimeIffGcdGtOne
import BealComponents.Arithmetic.CoprimeOfNoSharedPrime

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem pairwise_of_primitive_power_sum
    {a b c x y z : ℕ} (hx : x ≠ 0) (hy : y ≠ 0) (hz : z ≠ 0)
    (ha : a ≠ 0) (hg : Finset.gcd {a, b, c} id = 1)
    (heq : a ^ x + b ^ y = c ^ z) : a.Coprime b ∧ a.Coprime c ∧ b.Coprime c := by
  have hn (p : ℕ) (hp : Nat.Prime p) (hpa : p ∣ a) (hpb : p ∣ b) (hpc : p ∣ c) :
      False := by
    have hgt := (common_prime_iff_gcd_gt_one (b := b) (c := c) ha).mp
      ⟨p, hp, hpa, hpb, hpc⟩
    omega
  refine ⟨Internal.coprime_of_no_shared_prime ?_, Internal.coprime_of_no_shared_prime ?_,
    Internal.coprime_of_no_shared_prime ?_⟩
  · intro p hp hpa hpb
    exact hn p hp hpa hpb (prime_dvd_all_of_dvd_left_pair hp hpa hpb hx hy heq)
  · intro p hp hpa hpc
    exact hn p hp hpa (prime_dvd_all_of_dvd_outer_pair hp hpa hpc hx hz heq) hpc
  · intro p hp hpb hpc
    have heq' : b ^ y + a ^ x = c ^ z := by simpa only [Nat.add_comm] using heq
    exact hn p hp (prime_dvd_all_of_dvd_outer_pair hp hpb hpc hy hz heq') hpb hpc

end BealResearch
