/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ilakkuvaselvi Manoharan
-/
module

public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.RingTheory.Fintype
import TauCeti.NumberTheory.PrimitivePrimeDivisors.Zsigmondy

/-!
# Prime divisors of geometric and prime-power divisor sums

The Bang–Zsigmondy order witness divides the geometric sum and is congruent to one
modulo its order. Applied to a prime base, this gives a lower bound on an odd prime
divisor of the sum of divisors of a prime power. The bound specializes to the third
hypothesis in [Ilakkuvaselvi Manoharan's OEIS A374464 reduction](https://github.com/lefttosolve2/open-math-agents/pull/188764).
-/

open scoped BigOperators

public section

namespace TauCeti

/-- Outside the two Bang–Zsigmondy exceptions, the geometric sum through `q ^ a` has a
prime divisor `r` at which `q` has order `a + 1`. In particular, `a + 1` divides `r - 1`. -/
theorem exists_prime_orderOf_eq_and_dvd_geom_sum {q a : ℕ} (hq : 2 ≤ q) (ha : 1 ≤ a)
    (h₁ : ¬(a = 1 ∧ ∃ k : ℕ, q + 1 = 2 ^ k)) (h₅ : ¬(q = 2 ∧ a = 5)) :
    ∃ r : ℕ, r.Prime ∧ orderOf (q : ZMod r) = a + 1 ∧
      r ∣ (∑ i ∈ Finset.range (a + 1), q ^ i) ∧ a + 1 ∣ r - 1 := by
  obtain ⟨r, hr, hord⟩ := (exists_prime_orderOf_eq_iff hq (by omega : 2 ≤ a + 1)).2
    ⟨by
      rintro ⟨he, hs⟩
      exact h₁ ⟨by omega, hs⟩,
     by
      rintro ⟨hb, he⟩
      exact h₅ ⟨hb, by omega⟩⟩
  let : Fact r.Prime := ⟨hr⟩
  have hqZero : (q : ZMod r) ≠ 0 := by
    intro h
    rw [h, orderOf_zero] at hord
    omega
  have hqOne : (q : ZMod r) ≠ 1 := by
    intro h
    rw [h, orderOf_one] at hord
    omega
  have hpow : (q : ZMod r) ^ (a + 1) = 1 := by
    rw [← hord]
    exact pow_orderOf_eq_one _
  have hmul : (∑ i ∈ Finset.range (a + 1), (q : ZMod r) ^ i) * ((q : ZMod r) - 1) = 0 := by
    rw [geom_sum_mul, hpow, sub_self]
  have hsum := (mul_eq_zero.mp hmul).resolve_right (sub_ne_zero.mpr hqOne)
  refine ⟨r, hr, hord, ?_, ?_⟩
  · apply (ZMod.natCast_eq_zero_iff _ _).mp
    simpa only [Nat.cast_sum, Nat.cast_pow] using hsum
  · simpa only [hord] using ZMod.orderOf_dvd_card_sub_one hqZero

/-- For a prime `q` and `a ≥ 2`, the divisor sum of `q ^ a` has an odd prime divisor
at least `a + 2`. For `q = 2` and `a = 5`, the divisor `7` supplies the bound. -/
theorem exists_odd_prime_dvd_sigma_prime_pow_ge {q a : ℕ} (hq : q.Prime) (ha : 2 ≤ a) :
    ∃ r : ℕ, r.Prime ∧ Odd r ∧ r ∣ ArithmeticFunction.sigma 1 (q ^ a) ∧ a + 2 ≤ r := by
  by_cases hexc : q = 2 ∧ a = 5
  · obtain ⟨rfl, rfl⟩ := hexc
    refine ⟨7, by decide, by decide, ?_, by decide⟩
    rw [ArithmeticFunction.sigma_one_apply_prime_pow Nat.prime_two]
    decide
  obtain ⟨r, hr, _, hdiv, hmod⟩ :=
    exists_prime_orderOf_eq_and_dvd_geom_sum hq.two_le (by omega : 1 ≤ a)
      (by rintro ⟨he, _⟩; omega) hexc
  have hle := Nat.le_of_dvd (Nat.sub_pos_of_lt hr.one_lt) hmod
  refine ⟨r, hr, hr.odd_of_ne_two (by omega), ?_, by omega⟩
  simpa only [ArithmeticFunction.sigma_one_apply_prime_pow hq] using hdiv

end TauCeti
