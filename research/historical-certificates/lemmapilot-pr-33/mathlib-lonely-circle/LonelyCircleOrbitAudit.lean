import Mathlib.Analysis.Normed.Group.AddCircle

noncomputable section

namespace LonelyRunner.OrbitEscapeAudit

private def radius (x : ℝ) : ℝ := |x - round x|

/-- The exact bounded orbit statement from the pinned Lonely Runner research. -/
theorem bounded_escape (b k : ℕ) (x δ : ℝ) (hb : 2 ≤ b)
    (hδ : ((b : ℝ) + 1) * δ ≤ 1) (hk : δ ≤ (b : ℝ) ^ k * radius x) :
    ∃ j ≤ k, δ ≤ radius ((b : ℝ) ^ j * x) := by
  obtain ⟨j, hjk, hj⟩ := AddCircle.exists_le_norm_pow_nsmul_of_le
    (p := 1) (by norm_num) (b := b) (by omega) (x : UnitAddCircle)
    (r := δ) (k := k) hδ (by simpa only [UnitAddCircle.norm_eq, radius] using hk)
  have hj' : δ ≤ ‖((((b : ℝ) ^ j) * x : ℝ) : UnitAddCircle)‖ := by
    simpa only [← AddCircle.coe_nsmul, nsmul_eq_mul, Nat.cast_pow] using hj
  exact ⟨j, hjk, by simpa only [UnitAddCircle.norm_eq, radius] using hj'⟩

/-- The corresponding unbounded orbit statement with the original nonintegrality hypothesis. -/
theorem escape (b : ℕ) (x δ : ℝ) (hb : 2 ≤ b)
    (hδ : ((b : ℝ) + 1) * δ ≤ 1) (hx : ∀ z : ℤ, x ≠ z) :
    ∃ j : ℕ, δ ≤ radius ((b : ℝ) ^ j * x) := by
  have hx' : (x : UnitAddCircle) ≠ 0 := by
    intro h
    have hr : |x - round x| = 0 := by rw [← UnitAddCircle.norm_eq, h, norm_zero]
    exact hx (round x) (sub_eq_zero.mp (abs_eq_zero.mp hr))
  obtain ⟨j, hj⟩ := AddCircle.exists_le_norm_pow_nsmul
    (p := 1) (by norm_num) (b := b) (by omega) hx' (r := δ) hδ
  have hj' : δ ≤ ‖((((b : ℝ) ^ j) * x : ℝ) : UnitAddCircle)‖ := by
    simpa only [← AddCircle.coe_nsmul, nsmul_eq_mul, Nat.cast_pow] using hj
  exact ⟨j, by simpa only [UnitAddCircle.norm_eq, radius] using hj'⟩

#print axioms AddCircle.exists_le_norm_pow_nsmul_of_le
#print axioms AddCircle.exists_le_norm_pow_nsmul
#print axioms bounded_escape
#print axioms escape

end LonelyRunner.OrbitEscapeAudit
