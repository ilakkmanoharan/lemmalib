import Mathlib

namespace WilsonWinding

/-- Scalar consequence of sharing a good mass, not its graph/Haar construction. -/
theorem shared_mass_ratio (m n c a : ℝ)
    (hm : 0 < m) (ha : 0 < a)
    (hmc : a * m ≤ c) (hnc : a * n ≤ c)
    (hcm : c ≤ m) (hcn : c ≤ n) :
    a ≤ n / m ∧ n / m ≤ 1 / a := by
  constructor
  · exact (le_div_iff₀ hm).2 (hmc.trans hcn)
  · apply (div_le_iff₀ hm).2
    have h : n ≤ m / a := (le_div_iff₀ ha).2 (by
      simpa [mul_comm] using hnc.trans hcm)
    simpa [div_eq_mul_inv, mul_comm] using h

/-- Pointwise convex chord for the order-one inverse likelihood. -/
theorem inverse_chord (a r : ℝ) (ha : 0 < a)
    (har : a ≤ r) (hra : r ≤ 1 / a) :
    1 / r ≤ a + 1 / a - r := by
  have hr : 0 < r := lt_of_lt_of_le ha har
  have hp : 0 ≤ (r - a) * (1 / a - r) :=
    mul_nonneg (sub_nonneg.mpr har) (sub_nonneg.mpr hra)
  have hprod : a * (1 / a) = 1 := by
    field_simp [ne_of_gt ha]
  apply (div_le_iff₀ hr).2
  nlinarith only [hp, hprod]

end WilsonWinding

#print axioms WilsonWinding.shared_mass_ratio
#print axioms WilsonWinding.inverse_chord
