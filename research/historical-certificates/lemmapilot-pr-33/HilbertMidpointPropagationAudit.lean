import Mathlib.Algebra.Order.Group.Unbundled.Int

set_option autoImplicit false

namespace HilbertMidpointAudit

/-- A common affine step preserves an integer midpoint when twice the width of
its correction interval is smaller than the common denominator. The three
corrections then also form a midpoint. -/
theorem midpoint_preserved_of_bounded_corrections
    {P Q lo hi a b c a' b' c' da db dc : ℤ}
    (hwidth : 2 * (hi - lo) < Q)
    (hmid : a + c = 2 * b)
    (ha : Q * a' = P * a + da)
    (hb : Q * b' = P * b + db)
    (hc : Q * c' = P * c + dc)
    (hda : lo ≤ da ∧ da ≤ hi)
    (hdb : lo ≤ db ∧ db ≤ hi)
    (hdc : lo ≤ dc ∧ dc ≤ hi) :
    a' + c' = 2 * b' ∧ da + dc = 2 * db := by
  have hstep : Q * (a' + c' - 2 * b') = da + dc - 2 * db := by
    rw [Int.mul_sub, Int.mul_add, Int.mul_left_comm Q 2, ha, hb, hc]
    have hsum : P * a + P * c = 2 * (P * b) := by
      rw [← Int.mul_add, hmid, Int.mul_left_comm P 2]
    omega
  have hcorrection : da + dc - 2 * db = 0 :=
    Int.eq_zero_of_abs_lt_dvd ⟨_, hstep.symm⟩ (abs_lt.mpr ⟨by omega, by omega⟩)
  have hQ : Q ≠ 0 := by omega
  have hnext : a' + c' - 2 * b' = 0 :=
    (Int.mul_eq_zero.mp (hstep.trans hcorrection)).resolve_left hQ
  exact ⟨by omega, by omega⟩

-- This is the exact statement of the published hilbert_seven_midpoint_step.
theorem hilbert_seven_midpoint_step_replay (a b c a' b' c' da db dc : ℤ)
    (midpoint : a + c = 2 * b)
    (ha : 65536 * a' = 78125 * a + da)
    (hb : 65536 * b' = 78125 * b + db)
    (hc : 65536 * c' = 78125 * c + dc)
    (ra : 21 ≤ da ∧ da ≤ 23) (rb : 21 ≤ db ∧ db ≤ 23)
    (rc : 21 ≤ dc ∧ dc ≤ 23) : a' + c' = 2 * b' :=
  (midpoint_preserved_of_bounded_corrections (by decide) midpoint ha hb hc ra rb rc).1

#print axioms midpoint_preserved_of_bounded_corrections
#print axioms hilbert_seven_midpoint_step_replay

end HilbertMidpointAudit
