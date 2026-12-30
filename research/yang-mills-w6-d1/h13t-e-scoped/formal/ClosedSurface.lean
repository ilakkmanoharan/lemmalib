import Mathlib

namespace WilsonClosedSurface

/-- Exact finite weighted witness union bound. No independence of events is assumed.
    The cover and individual witness bounds are explicit inputs, not physics conclusions. -/
theorem finite_witness_union_bound {Ω ι : Type*} [Fintype Ω] [Fintype ι]
    (w : Ω → ℝ) (hw : ∀ x, 0 ≤ w x)
    (bad : Ω → Bool) (witness : ι → Ω → Bool)
    (cover : ∀ x, bad x = true → ∃ i, witness i x = true)
    (q : ℝ)
    (hbound : ∀ i, (∑ x : Ω, if witness i x = true then w x else 0) ≤ q) :
    (∑ x : Ω, if bad x = true then w x else 0) ≤ (Fintype.card ι : ℝ) * q := by
  classical
  have hn (x : Ω) (i : ι) : 0 ≤ (if witness i x = true then w x else 0) := by
    by_cases h : witness i x = true
    · simpa [h] using hw x
    · simp [h]
  calc
    _ ≤ ∑ x : Ω, ∑ i : ι, (if witness i x = true then w x else 0) := by
      apply Finset.sum_le_sum
      intro x _
      by_cases hb : bad x = true
      · obtain ⟨i, hi⟩ := cover x hb
        have hs : (if witness i x = true then w x else 0) ≤
            ∑ j : ι, (if witness j x = true then w x else 0) :=
          Finset.single_le_sum (fun j _ => hn x j) (Finset.mem_univ i)
        simpa [hb, hi] using hs
      · rw [if_neg hb]
        exact Finset.sum_nonneg (fun i _ => hn x i)
    _ = ∑ i : ι, ∑ x : Ω, (if witness i x = true then w x else 0) := by
      exact Finset.sum_comm
    _ ≤ ∑ i : ι, q := Finset.sum_le_sum (fun i _ => hbound i)
    _ = _ := by simp [nsmul_eq_mul]

/-- Deletion identity implies a closed-event bound if partition monotonicity holds. -/
theorem deletion_probability_le (z zdel q : ℝ) (hz : 0 < z)
    (hdel : zdel ≤ z) (hq : 0 ≤ q) : q * zdel / z ≤ q := by
  exact (div_le_iff₀ hz).2 (mul_le_mul_of_nonneg_left hdel hq)

/-- Signed generating series parity split, expressed as a normalized identity. -/
theorem signed_parity_ratio (even odd : ℝ) (h : 0 < even + odd) :
    (even - odd) / (even + odd) = 1 - 2 * (odd / (even + odd)) := by
  field_simp [ne_of_gt h] <;> ring

end WilsonClosedSurface

#print axioms WilsonClosedSurface.finite_witness_union_bound
#print axioms WilsonClosedSurface.deletion_probability_le
#print axioms WilsonClosedSurface.signed_parity_ratio
