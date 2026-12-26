/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
module

public import Mathlib.NumberTheory.ArithmeticFunction.Misc
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.RingTheory.Fintype
import TauCeti.NumberTheory.PrimitivePrimeDivisors.Zsigmondy

/-!
# A large prime divisor of an odd prime-power divisor sum

Bang–Zsigmondy gives a prime modulo which an odd prime `q` has order `a + 1` for `a ≥ 2`.
It divides `1 + q + ⋯ + q^a` and is at least `a + 2`. The exact divisor-sum statement is the
third hypothesis in [Ilakkuvaselvi Manoharan's OEIS A374464 reduction](https://github.com/lefttosolve2/open-math-agents/pull/188764).
-/

open scoped BigOperators

public section

namespace TauCeti

/-- For an odd prime `q` and `a ≥ 2`, the divisor sum of `q^a` has an odd prime divisor
at least `a + 2`. -/
theorem exists_odd_prime_dvd_sigma_prime_pow_ge {q a : ℕ} (hq : q.Prime) (hqOdd : Odd q)
    (ha : 2 ≤ a) :
    ∃ r : ℕ, r.Prime ∧ Odd r ∧ r ∣ ArithmeticFunction.sigma 1 (q ^ a) ∧ a + 2 ≤ r := by
  have hqThree : 3 ≤ q := by
    have hqTwo := hq.two_le
    obtain ⟨k, hk⟩ := hqOdd
    omega
  obtain ⟨r, hr, hord⟩ := exists_prime_orderOf_eq hqThree (show 3 ≤ a + 1 by omega)
  let : Fact r.Prime := ⟨hr⟩
  have hrLarge : a + 1 < r := by
    simpa only [hord] using ZMod.orderOf_lt hr.one_lt (q : ZMod r)
  have hpow : (q : ZMod r) ^ (a + 1) = 1 := by
    rw [← hord]
    exact pow_orderOf_eq_one _
  have hqOne : (q : ZMod r) ≠ 1 := by
    intro h
    rw [h, orderOf_one] at hord
    omega
  have hsum : (∑ i ∈ Finset.range (a + 1), (q : ZMod r) ^ i) = 0 := by
    have hmul : (∑ i ∈ Finset.range (a + 1), (q : ZMod r) ^ i) * ((q : ZMod r) - 1) = 0 := by
      rw [geom_sum_mul, hpow, sub_self]
    exact (mul_eq_zero.mp hmul).resolve_right (sub_ne_zero.mpr hqOne)
  have hdvd : r ∣ ArithmeticFunction.sigma 1 (q ^ a) := by
    apply (ZMod.natCast_eq_zero_iff _ _).mp
    simpa only [ArithmeticFunction.sigma_one_apply_prime_pow hq, Nat.cast_sum, Nat.cast_pow]
      using hsum
  exact ⟨r, hr, hr.odd_of_ne_two (by omega), hdvd, by omega⟩

end TauCeti
