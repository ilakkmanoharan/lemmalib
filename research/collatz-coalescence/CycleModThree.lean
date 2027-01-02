import FormalConjectures.Wikipedia.CollatzConjecture

/-!
# A modulus-96 restriction on positive Collatz cycle minima

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA
ORCID 0009-0008-8073-5416

The ordinary Collatz map has only even predecessors at multiples of three.
A positive periodic orbit therefore avoids multiples of three. Four explicit
shortcut descents then refine the usual `3 mod 4` minimum condition to eight
classes modulo 96. The final implication isolates the remaining periodic
descent hypothesis in the exact arithmetic scope of Left to Solve's
`CollatzConjecture.collatz_conjecture.R1.H2.R1.H3`.
-/

namespace CollatzCycleModThree

open CollatzConjecture

theorem iterate_multiple_three_trace (n k : ℕ) (h : 3 ∣ collatzStep^[k] n) :
    n = 2 ^ k * collatzStep^[k] n := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hiter : collatzStep^[k + 1] n = collatzStep (collatzStep^[k] n) := by
      rw [Nat.add_comm k 1, Function.iterate_add_apply, Function.iterate_one]
    rw [hiter] at h ⊢
    let u := collatzStep^[k] n
    have hpre : u = 2 * collatzStep u ∧ 3 ∣ u := by
      change 3 ∣ collatzStep u at h
      by_cases he : Even u
      · simp only [collatzStep, if_pos he] at h ⊢
        obtain ⟨q, hq⟩ := he
        omega
      · simp only [collatzStep, if_neg he] at h
        omega
    change n = 2 ^ (k + 1) * collatzStep u
    rw [Nat.pow_succ, Nat.mul_assoc, ← hpre.1]
    exact ih hpre.2

theorem periodic_not_multiple_three {n k : ℕ} (hn : 0 < n) (hk : 0 < k)
    (hcycle : collatzStep^[k] n = n) : ¬ 3 ∣ n := by
  intro hd
  have hfixed := iterate_multiple_three_trace n k (hcycle.symm ▸ hd)
  rw [hcycle] at hfixed
  have hp : 1 < (2 : ℕ) ^ k := Nat.one_lt_pow (by omega : k ≠ 0) (by decide)
  have hlt := Nat.mul_lt_mul_of_pos_right hp hn
  rw [one_mul, ← hfixed] at hlt
  exact (Nat.lt_irrefl n) hlt

private def shortcut (n : ℕ) : ℕ :=
  if n % 2 = 0 then n / 2 else (3 * n + 1) / 2

private theorem shortcut_even (n : ℕ) (h : n % 2 = 0) : shortcut n = n / 2 := by
  simp [shortcut, h]

private theorem shortcut_odd (n : ℕ) (h : n % 2 = 1) :
    shortcut n = (3 * n + 1) / 2 := by
  simp [shortcut, show n % 2 ≠ 0 by omega]

private theorem shortcut_step (n : ℕ) : ∃ k, collatzStep^[k] n = shortcut n := by
  by_cases h : n % 2 = 0
  · use 1
    simp [collatzStep, shortcut, Nat.even_iff, h]
  · use 2
    have hodd : n % 2 = 1 := by omega
    have he : (3 * n + 1) % 2 = 0 := by omega
    rw [show (2 : ℕ) = 1 + 1 by decide, Function.iterate_add_apply, Function.iterate_one]
    simp [collatzStep, shortcut, Nat.even_iff, h, he]

private theorem shortcut_iterate (n j : ℕ) : ∃ k, collatzStep^[k] n = shortcut^[j] n := by
  induction j with
  | zero => exact ⟨0, rfl⟩
  | succ j ih =>
    obtain ⟨k, hk⟩ := ih
    obtain ⟨l, hl⟩ := shortcut_step (shortcut^[j] n)
    refine ⟨l + k, ?_⟩
    rw [Function.iterate_add_apply, hk, hl, Nat.add_comm j 1, Function.iterate_add_apply,
      Function.iterate_one]

private theorem orbit_minimum_mod4 {n : ℕ} (hn : 1 < n)
    (hmin : ∀ i, n ≤ collatzStep^[i] n) : n % 4 = 3 := by
  by_contra hmod
  by_cases he : n % 2 = 0
  · obtain ⟨i, hi⟩ := shortcut_step n
    have h := hmin i
    rw [hi, shortcut_even _ he] at h
    omega
  · have hodd : n % 2 = 1 := by omega
    have hquarter : n % 4 = 1 := by omega
    have hnext : ((3 * n + 1) / 2) % 2 = 0 := by omega
    obtain ⟨i, hi⟩ := shortcut_iterate n 2
    have h := hmin i
    rw [hi] at h
    change n ≤ shortcut (shortcut n) at h
    rw [shortcut_odd _ hodd, shortcut_even _ hnext] at h
    omega

private theorem excluded_minimum_residues (n : ℕ) (hmin : ∀ i, n ≤ collatzStep^[i] n)
    (h : n % 32 = 3 ∨ n % 32 = 11 ∨ n % 32 = 19 ∨ n % 32 = 23) : False := by
  let q := n / 32
  rcases h with h | h | h | h
  · have hn : n = 32 * q + 3 := by omega
    have h1 : shortcut (32 * q + 3) = 48 * q + 5 := by
      rw [shortcut_odd _ (by omega)]
      omega
    have h2 : shortcut (48 * q + 5) = 72 * q + 8 := by
      rw [shortcut_odd _ (by omega)]
      omega
    have h3 : shortcut (72 * q + 8) = 36 * q + 4 := by
      rw [shortcut_even _ (by omega)]
      omega
    have h4 : shortcut (36 * q + 4) = 18 * q + 2 := by
      rw [shortcut_even _ (by omega)]
      omega
    obtain ⟨i, hi⟩ := shortcut_iterate n 4
    have hsmall := hmin i
    rw [hi, hn] at hsmall
    change 32 * q + 3 ≤ shortcut (shortcut (shortcut (shortcut (32 * q + 3)))) at hsmall
    rw [h1, h2, h3, h4] at hsmall
    omega
  · have hn : n = 32 * q + 11 := by omega
    have h1 : shortcut (32 * q + 11) = 48 * q + 17 := by
      rw [shortcut_odd _ (by omega)]
      omega
    have h2 : shortcut (48 * q + 17) = 72 * q + 26 := by
      rw [shortcut_odd _ (by omega)]
      omega
    have h3 : shortcut (72 * q + 26) = 36 * q + 13 := by
      rw [shortcut_even _ (by omega)]
      omega
    have h4 : shortcut (36 * q + 13) = 54 * q + 20 := by
      rw [shortcut_odd _ (by omega)]
      omega
    have h5 : shortcut (54 * q + 20) = 27 * q + 10 := by
      rw [shortcut_even _ (by omega)]
      omega
    obtain ⟨i, hi⟩ := shortcut_iterate n 5
    have hsmall := hmin i
    rw [hi, hn] at hsmall
    change 32 * q + 11 ≤
      shortcut (shortcut (shortcut (shortcut (shortcut (32 * q + 11))))) at hsmall
    rw [h1, h2, h3, h4, h5] at hsmall
    omega
  · have hn : n = 32 * q + 19 := by omega
    have h1 : shortcut (32 * q + 19) = 48 * q + 29 := by
      rw [shortcut_odd _ (by omega)]
      omega
    have h2 : shortcut (48 * q + 29) = 72 * q + 44 := by
      rw [shortcut_odd _ (by omega)]
      omega
    have h3 : shortcut (72 * q + 44) = 36 * q + 22 := by
      rw [shortcut_even _ (by omega)]
      omega
    have h4 : shortcut (36 * q + 22) = 18 * q + 11 := by
      rw [shortcut_even _ (by omega)]
      omega
    obtain ⟨i, hi⟩ := shortcut_iterate n 4
    have hsmall := hmin i
    rw [hi, hn] at hsmall
    change 32 * q + 19 ≤ shortcut (shortcut (shortcut (shortcut (32 * q + 19)))) at hsmall
    rw [h1, h2, h3, h4] at hsmall
    omega
  · have hn : n = 32 * q + 23 := by omega
    have h1 : shortcut (32 * q + 23) = 48 * q + 35 := by
      rw [shortcut_odd _ (by omega)]
      omega
    have h2 : shortcut (48 * q + 35) = 72 * q + 53 := by
      rw [shortcut_odd _ (by omega)]
      omega
    have h3 : shortcut (72 * q + 53) = 108 * q + 80 := by
      rw [shortcut_odd _ (by omega)]
      omega
    have h4 : shortcut (108 * q + 80) = 54 * q + 40 := by
      rw [shortcut_even _ (by omega)]
      omega
    have h5 : shortcut (54 * q + 40) = 27 * q + 20 := by
      rw [shortcut_even _ (by omega)]
      omega
    obtain ⟨i, hi⟩ := shortcut_iterate n 5
    have hsmall := hmin i
    rw [hi, hn] at hsmall
    change 32 * q + 23 ≤
      shortcut (shortcut (shortcut (shortcut (shortcut (32 * q + 23))))) at hsmall
    rw [h1, h2, h3, h4, h5] at hsmall
    omega

theorem periodic_minimum_mod96 {n k : ℕ} (hn : 0 < n) (hk : 0 < k)
    (hcycle : collatzStep^[k] n = n) (hmod : n % 4 = 3)
    (hmin : ∀ i, n ≤ collatzStep^[i] n) :
    n % 96 = 7 ∨ n % 96 = 31 ∨ n % 96 = 47 ∨ n % 96 = 59 ∨
    n % 96 = 71 ∨ n % 96 = 79 ∨ n % 96 = 91 ∨ n % 96 = 95 := by
  have h3 := periodic_not_multiple_three hn hk hcycle
  have h32 : ¬ (n % 32 = 3 ∨ n % 32 = 11 ∨ n % 32 = 19 ∨ n % 32 = 23) :=
    excluded_minimum_residues n hmin
  have hr : n % 96 < 96 := Nat.mod_lt _ (by decide)
  have hr4 : n % 96 % 4 = n % 4 := Nat.mod_mod_of_dvd _ (by decide)
  have hr32 : n % 96 % 32 = n % 32 := Nat.mod_mod_of_dvd _ (by decide)
  have hr3 : n % 96 % 3 = n % 3 := Nat.mod_mod_of_dvd _ (by decide)
  have classes : ∀ r : Fin 96, r.val % 4 = 3 → r.val % 3 ≠ 0 →
      ¬ (r.val % 32 = 3 ∨ r.val % 32 = 11 ∨ r.val % 32 = 19 ∨ r.val % 32 = 23) →
      (r.val = 7 ∨ r.val = 31 ∨ r.val = 47 ∨ r.val = 59 ∨
        r.val = 71 ∨ r.val = 79 ∨ r.val = 91 ∨ r.val = 95) := by decide
  exact classes ⟨n % 96, hr⟩ (hr4.trans hmod) (by rw [hr3]; omega)
    (by rw [hr32]; exact h32)

theorem periodic_descent_of_mod96
    (h : ∀ n k : ℕ, 1000 ≤ n →
      (n % 96 = 7 ∨ n % 96 = 31 ∨ n % 96 = 47 ∨ n % 96 = 59 ∨
        n % 96 = 71 ∨ n % 96 = 79 ∨ n % 96 = 91 ∨ n % 96 = 95) →
      0 < k → collatzStep^[k] n = n → ∃ i, collatzStep^[i] n < n) :
    ∀ n k : ℕ, 1000 ≤ n → n % 4 = 3 → 0 < k → collatzStep^[k] n = n →
      ∃ i, collatzStep^[i] n < n := by
  intro n k hn hm hk hcycle
  by_contra hb
  have hmin (i : ℕ) : n ≤ collatzStep^[i] n :=
    Nat.le_of_not_gt (fun hi => hb ⟨i, hi⟩)
  exact hb (h n k hn (periodic_minimum_mod96 (by omega) hk hcycle hm hmin) hk hcycle)

theorem nontrivial_periodic_minimum_mod96 {n k : ℕ} (hn : 1 < n) (hk : 0 < k)
    (hcycle : collatzStep^[k] n = n) (hmin : ∀ i, n ≤ collatzStep^[i] n) :
    n % 96 = 7 ∨ n % 96 = 31 ∨ n % 96 = 47 ∨ n % 96 = 59 ∨
    n % 96 = 71 ∨ n % 96 = 79 ∨ n % 96 = 91 ∨ n % 96 = 95 :=
  periodic_minimum_mod96 (by omega) hk hcycle (orbit_minimum_mod4 hn hmin) hmin

theorem periodic_descent_of_two_mod96_families
    (h₁ : ∀ n k : ℕ, 1000 ≤ n →
      (n % 96 = 7 ∨ n % 96 = 31 ∨ n % 96 = 79 ∨ n % 96 = 91) →
      0 < k → collatzStep^[k] n = n → ∃ i, collatzStep^[i] n < n)
    (h₂ : ∀ n k : ℕ, 1000 ≤ n →
      (n % 96 = 47 ∨ n % 96 = 59 ∨ n % 96 = 71 ∨ n % 96 = 95) →
      0 < k → collatzStep^[k] n = n → ∃ i, collatzStep^[i] n < n) :
    ∀ n k : ℕ, 1000 ≤ n → n % 4 = 3 → 0 < k → collatzStep^[k] n = n →
      ∃ i, collatzStep^[i] n < n := by
  apply periodic_descent_of_mod96
  intro n k hn hclasses hk hcycle
  by_cases hfamily : n % 96 = 7 ∨ n % 96 = 31 ∨ n % 96 = 79 ∨ n % 96 = 91
  · exact h₁ n k hn hfamily hk hcycle
  · exact h₂ n k hn (by omega) hk hcycle

#print axioms iterate_multiple_three_trace
#print axioms periodic_not_multiple_three
#print axioms periodic_minimum_mod96
#print axioms periodic_descent_of_mod96
#print axioms nontrivial_periodic_minimum_mod96
#print axioms periodic_descent_of_two_mod96_families

end CollatzCycleModThree
