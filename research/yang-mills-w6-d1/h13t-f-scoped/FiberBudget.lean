import Mathlib

namespace WilsonFiber

/-- Summing the pointwise odds bound over matching suffixes preserves it. -/
theorem suffix_sum_comparison {ι : Type*} (s : Finset ι)
    (a b : ι → ℝ) (K : ℝ)
    (h : ∀ i ∈ s, a i ≤ K * b i) :
    (∑ i ∈ s, a i) ≤ K * (∑ i ∈ s, b i) := by
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum h

/-- For positive binary suffix masses, the fair-mixture likelihood
    increments are controlled by a two-sided orbit odds comparison. -/
theorem bit_likelihood_bounds (a b K : ℝ) (ha : 0 < a) (hb : 0 < b)
    (hK : 1 ≤ K) (hab : a ≤ K * b) (hba : b ≤ K * a) :
    2 / (1 + K) ≤ 2 * a / (a + b) ∧
    2 * a / (a + b) ≤ 2 * K / (1 + K) := by
  have h1 : 0 < 1 + K := by linarith
  have h2 : 0 < a + b := add_pos ha hb
  constructor
  · apply (div_le_div_iff₀ h1 h2).2
    nlinarith
  · apply (div_le_div_iff₀ h2 h1).2
    nlinarith

/-- Exact conditional inverse moment excess at exponent one, for a fair
    binary mixture and positive suffix masses a,b. -/
theorem inverse_moment_excess (a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    (a + b) / (4*a) + (a+b) / (4*b) - 1 =
      (a-b)^2 / (4*a*b) := by
  have hane : a ≠ 0 := ne_of_gt ha
  have hbne : b ≠ 0 := ne_of_gt hb
  field_simp [hane, hbne] <;> ring

#print axioms suffix_sum_comparison
#print axioms bit_likelihood_bounds
#print axioms inverse_moment_excess
end WilsonFiber
