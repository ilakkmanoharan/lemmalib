/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import Mathlib.Analysis.Normed.Group.AddCircle

/-!
# Finite escape under circle multiplication

A point on the additive circle reaches an explicit distance from zero within a specified
number of iterates, provided the same distance would be reached without reduction modulo the
period. This theorem is a bounded version of the circle escape step from Ilakkuvaselvi
Manoharan's [Lonely Runner research](https://github.com/lefttosolve2/open-math-agents/pull/251064).
The period-general proof was checked in [Mathlib PR #47400](https://github.com/leanprover-community/mathlib4/pull/47400).
-/

public section

namespace AddCircle

private theorem norm_nsmul_eq_mul_of_both_lt {p : ℝ} (hp : 0 < p) {b : ℕ} (hb : 0 < b)
    {x : AddCircle p} {r : ℝ} (hr : ((b : ℝ) + 1) * r ≤ p)
    (hx : ‖x‖ < r) (hbx : ‖b • x‖ < r) : ‖b • x‖ = (b : ℝ) * ‖x‖ := by
  obtain ⟨x⟩ := x
  change ‖(x : AddCircle p)‖ < r at hx
  change ‖b • (x : AddCircle p)‖ < r at hbx
  change ‖b • (x : AddCircle p)‖ = (b : ℝ) * ‖(x : AddCircle p)‖
  have hb' : (0 : ℝ) < b := Nat.cast_pos.mpr hb
  rw [← coe_nsmul, nsmul_eq_mul, norm_eq] at hbx ⊢
  rw [norm_eq] at hx ⊢
  obtain ⟨hx₁, hx₂⟩ := abs_lt.mp hx
  obtain ⟨hbx₁, hbx₂⟩ := abs_lt.mp hbx
  let z := round (p⁻¹ * ((b : ℝ) * x)) - (b : ℤ) * round (p⁻¹ * x)
  have hz₁ : -p < (z : ℝ) * p := by
    dsimp [z]
    push_cast
    nlinarith only [hr, mul_lt_mul_of_pos_left hx₁ hb', hbx₂]
  have hz₂ : (z : ℝ) * p < p := by
    dsimp [z]
    push_cast
    nlinarith only [hr, mul_lt_mul_of_pos_left hx₂ hb', hbx₁]
  have hz₁' : -1 < z := by
    exact_mod_cast (lt_of_mul_lt_mul_right (a := p) (by simpa using hz₁) hp.le :
      (-1 : ℝ) < (z : ℝ))
  have hz₂' : z < 1 := by
    exact_mod_cast (lt_of_mul_lt_mul_right (a := p) (by simpa using hz₂) hp.le :
      (z : ℝ) < (1 : ℝ))
  have hz : z = 0 := by omega
  have hround : round (p⁻¹ * ((b : ℝ) * x)) = (b : ℤ) * round (p⁻¹ * x) :=
    sub_eq_zero.mp hz
  rw [hround]
  push_cast
  rw [mul_assoc, ← mul_sub, abs_mul, abs_of_nonneg hb'.le]

/-- If `b ^ k * ‖x‖` reaches `r`, one of the first `k + 1` iterates of multiplication by
`b` reaches distance at least `r` from zero, provided `(b + 1) * r ≤ p`. -/
theorem exists_le_norm_pow_nsmul_of_le {p : ℝ} (hp : 0 < p) {b : ℕ} (hb : 0 < b)
    (x : AddCircle p) {r : ℝ} {k : ℕ} (hr : ((b : ℝ) + 1) * r ≤ p)
    (hk : r ≤ (b : ℝ) ^ k * ‖x‖) : ∃ j ≤ k, r ≤ ‖b ^ j • x‖ := by
  by_contra! h
  have growth (j : ℕ) (hj : j ≤ k) : ‖b ^ j • x‖ = (b : ℝ) ^ j * ‖x‖ := by
    induction j with
    | zero => simp
    | succ j ih =>
      have he : b ^ (j + 1) • x = b • (b ^ j • x) := by rw [pow_succ, mul_nsmul]
      rw [he, norm_nsmul_eq_mul_of_both_lt hp hb hr (h j (by omega)) (he ▸ h (j + 1) hj),
        ih (by omega), pow_succ', mul_assoc]
  exact (not_le.mpr (h k le_rfl)) (by rwa [growth k le_rfl])

end AddCircle
