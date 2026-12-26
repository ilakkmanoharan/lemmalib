import TauCeti.NumberTheory.PrimitivePrimeDivisors.PrimePowerDivisorSum

open scoped BigOperators

#print axioms TauCeti.exists_prime_orderOf_eq_and_dvd_geom_sum
#print axioms TauCeti.exists_odd_prime_dvd_sigma_prime_pow_ge

example : ∃ r : ℕ, r.Prime ∧ orderOf ((4 : ℕ) : ZMod r) = 3 ∧
    r ∣ (∑ i ∈ Finset.range 3, (4 : ℕ) ^ i) ∧ 3 ∣ r - 1 := by
  exact TauCeti.exists_prime_orderOf_eq_and_dvd_geom_sum (q := 4) (a := 2)
    (by decide) (by decide) (by rintro ⟨he, _⟩; omega) (by decide)

example : ∃ r : ℕ, r.Prime ∧ Odd r ∧
    r ∣ ArithmeticFunction.sigma 1 ((2 : ℕ) ^ 5) ∧ 7 ≤ r := by
  exact TauCeti.exists_odd_prime_dvd_sigma_prime_pow_ge (a := 5) Nat.prime_two (by decide)

example {q a : ℕ} (hq : q.Prime) (_hqOdd : Odd q) (ha : 2 ≤ a) :
    ∃ r : ℕ, r.Prime ∧ Odd r ∧ r ∣ ArithmeticFunction.sigma 1 (q ^ a) ∧ a + 2 ≤ r :=
  TauCeti.exists_odd_prime_dvd_sigma_prime_pow_ge hq ha
