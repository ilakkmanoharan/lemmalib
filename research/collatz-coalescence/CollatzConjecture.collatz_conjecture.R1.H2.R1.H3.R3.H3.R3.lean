import OMAReductions.R_CollatzConjecture_collatz_conjecture_R1_H2_R1_H3_R3

-- Credit: @ilakkmanoharan (AI-assisted by OpenAI Codex)
-- Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA
-- ORCID: https://orcid.org/0009-0008-8073-5416

/-!
# Coprime cycle minima in the Crandall–Eliahou corridor

The two hypotheses retain the registered period and power inequalities and
split the 19 residue classes by the two possible nonzero residues modulo 3.
The implication rules out the third lift of each residue class modulo 768:
every reverse step in an orbit ending at a multiple of 3 must be doubling.
-/

namespace OMA.R_CollatzConjecture_collatz_conjecture_R1_H2_R1_H3_R3_H3_R3

open CollatzConjecture

lemma iterate_multiple_three_trace (n k : ℕ) (h : 3 ∣ collatzStep^[k] n) :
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

lemma periodic_not_multiple_three {n k : ℕ} (hn : 0 < n) (hk : 0 < k)
    (hcycle : collatzStep^[k] n = n) : ¬ 3 ∣ n := by
  intro hd
  have hfixed := iterate_multiple_three_trace n k (hcycle.symm ▸ hd)
  rw [hcycle] at hfixed
  have hp : 1 < (2 : ℕ) ^ k := Nat.one_lt_pow (by omega : k ≠ 0) (by decide)
  have hlt := Nat.mul_lt_mul_of_pos_right hp hn
  rw [one_mul, ← hfixed] at hlt
  exact (Nat.lt_irrefl n) hlt

/-- The corridor excludes minima congruent to 1 modulo 3. -/
def H1 : Prop :=
  ∀ n k o e : ℕ,
    100000 ≤ n →
    n % 256 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231, 239, 251, 255] : List ℕ) →
    n % 3 = 1 →
    971 ≤ o → 1539 ≤ e → 2510 ≤ k → o + e = k →
    3 ^ o < 2 ^ e →
    2 ^ e * n ^ o ≤ (3 * n + 1) ^ o →
    collatzStep^[k] n = n →
    ∃ i : ℕ, collatzStep^[i] n < n

/-- The corridor excludes minima congruent to 2 modulo 3. -/
def H2 : Prop :=
  ∀ n k o e : ℕ,
    100000 ≤ n →
    n % 256 ∈ ([27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231, 239, 251, 255] : List ℕ) →
    n % 3 = 2 →
    971 ≤ o → 1539 ≤ e → 2510 ≤ k → o + e = k →
    3 ^ o < 2 ^ e →
    2 ^ e * n ^ o ≤ (3 * n + 1) ^ o →
    collatzStep^[k] n = n →
    ∃ i : ℕ, collatzStep^[i] n < n

theorem main : H1 → H2 → OMA.R_CollatzConjecture_collatz_conjecture_R1_H2_R1_H3_R3.H3 := by
  intro h₁ h₂ n k o e hn hr ho he hk hcount hlow hu hcycle
  have hc := periodic_not_multiple_three (by omega) (by omega) hcycle
  rcases (show n % 3 = 1 ∨ n % 3 = 2 by omega) with hmod | hmod
  · exact h₁ n k o e hn hr hmod ho he hk hcount hlow hu hcycle
  · exact h₂ n k o e hn hr hmod ho he hk hcount hlow hu hcycle

end OMA.R_CollatzConjecture_collatz_conjecture_R1_H2_R1_H3_R3_H3_R3
