/-
Copyright (c) 2026 Ilakkuvaselvi Manoharan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ilakkuvaselvi Manoharan
-/
import Mathlib.Algebra.Ring.GeomSum

open Finset

/-- Clearing denominators in a finite affine recurrence gives a weighted geometric sum of the
time-dependent additive terms. No assumptions on the multipliers are needed. -/
theorem pow_mul_eq_pow_mul_add_weighted_sum_of_mul_succ_eq
    {R : Type*} [CommSemiring R] (a d : R) (u c : ℕ → R) (n : ℕ)
    (h : ∀ i < n, d * u (i + 1) = a * u i + c i) :
    d ^ n * u n = a ^ n * u 0 + ∑ i ∈ range n, a ^ (n - 1 - i) * d ^ i * c i := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hprev := ih (fun i hi => h i (Nat.lt_succ_of_lt hi))
    have hsum :
        (∑ i ∈ range (n + 1), a ^ (n + 1 - 1 - i) * d ^ i * c i) =
          a * (∑ i ∈ range n, a ^ (n - 1 - i) * d ^ i * c i) + d ^ n * c n := by
      rw [sum_range_succ, mul_sum]
      simp only [Nat.add_sub_cancel, Nat.sub_self, pow_zero, one_mul]
      congr 1
      apply sum_congr rfl
      intro i hi
      have hidx : n - i = (n - 1 - i) + 1 := by
        have hi' := mem_range.mp hi
        omega
      rw [hidx, pow_succ]
      ac_rfl
    calc
      d ^ (n + 1) * u (n + 1) = d ^ n * (d * u (n + 1)) := by
        rw [pow_succ, mul_assoc]
      _ = a * (d ^ n * u n) + d ^ n * c n := by
        rw [h n (Nat.lt_succ_self n), mul_add]
        ac_rfl
      _ = a ^ (n + 1) * u 0 + ∑ i ∈ range (n + 1), a ^ (n + 1 - 1 - i) * d ^ i * c i := by
        rw [hprev, hsum, pow_succ, mul_add, add_assoc]
        ac_rfl

/-- The denominator-cleared return formula with varying corrections for the fixed-seven
Hilbert curve map. The recurrence supplies the explicit dynamical premise. -/
example (u digit : ℕ → ℕ) (n : ℕ)
    (h : ∀ i < n, 65536 * u (i + 1) = 78125 * u i + digit i) :
    65536 ^ n * u n =
      78125 ^ n * u 0 + ∑ i ∈ range n, 78125 ^ (n - 1 - i) * 65536 ^ i * digit i :=
  pow_mul_eq_pow_mul_add_weighted_sum_of_mul_succ_eq 78125 65536 u digit n h

#print axioms pow_mul_eq_pow_mul_add_weighted_sum_of_mul_succ_eq
