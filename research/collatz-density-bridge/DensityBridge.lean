import FormalConjectures.Wikipedia.CollatzConjecture

/-!
# Finite-count forms of lower density for ordinary Collatz predecessors

Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA.
ORCID: 0009-0008-8073-5416. OpenAI Codex assisted with formalization.

The external positive-density theorem is due to Lech Mazur. The results here
transfer its finite-count conclusion to the forms registered at Left to Solve.
-/

namespace CollatzDensityBridge

open CollatzConjecture
open scoped Classical

/-- A lower bound for a natural-valued count can be expressed with a natural
reciprocal constant. -/
theorem exists_nat_multiplier {f : ℕ → ℕ} {c : ℝ} (hc : 0 < c) {N : ℕ}
    (h : ∀ X : ℕ, N ≤ X → c * (X : ℝ) ≤ (f X : ℝ)) :
    ∃ d : ℕ, 0 < d ∧ ∀ X : ℕ, N ≤ X → X ≤ d * f X := by
  obtain ⟨d, hd⟩ := exists_nat_gt (1 / c)
  have hdc : (1 : ℝ) ≤ (d : ℝ) * c := (div_le_iff₀ hc).mp hd.le
  have hdpos : 0 < d := by
    by_contra! hzero
    have : d = 0 := by omega
    norm_num [this] at hdc
  refine ⟨d, hdpos, ?_⟩
  intro X hX
  have hcast : (X : ℝ) ≤ (d : ℝ) * (f X : ℝ) := calc
    (X : ℝ) = 1 * (X : ℝ) := (one_mul _).symm
    _ ≤ ((d : ℝ) * c) * (X : ℝ) := mul_le_mul_of_nonneg_right hdc (Nat.cast_nonneg X)
    _ = (d : ℝ) * (c * (X : ℝ)) := mul_assoc _ _ _
    _ ≤ (d : ℝ) * (f X : ℝ) := mul_le_mul_of_nonneg_left (h X hX) (Nat.cast_nonneg d)
  exact_mod_cast hcast

/-- The finite count used for ordinary predecessors at Left to Solve. -/
noncomputable def hitCount (a X : ℕ) : ℕ :=
  ((Finset.range X).filter (fun n => ∃ t : ℕ, collatzStep^[t] n = a)).card

/-- Lech Mazur's source counts only positive starts. The exact count agrees
with the desk's count for a positive target, since zero is fixed. -/
theorem count_positive_eq_hitCount {a : ℕ} (ha : 0 < a) (X : ℕ) :
    @Nat.count (fun n => 0 < n ∧ ∃ t : ℕ, collatzStep^[t] n = a)
      (fun _ => Classical.propDecidable _) X = hitCount a X := by
  rw [Nat.count_eq_card_filter_range, hitCount]
  apply congrArg Finset.card
  ext n
  simp only [Finset.mem_filter]
  refine and_congr_right fun _ => ⟨And.right, ?_⟩
  intro hn
  refine ⟨?_, hn⟩
  by_contra! hzero
  have hn0 : n = 0 := by omega
  obtain ⟨t, ht⟩ := hn
  have hz : collatzStep 0 = 0 := by decide
  have ht0 : collatzStep^[t] 0 = 0 := Function.iterate_fixed hz t
  rw [hn0, ht0] at ht
  omega

/-- The published real-valued positive-start bound gives the all-cutoffs
natural-valued bound registered as `R3.H2`. -/
theorem all_cutoffs_of_real_density
    (h : ∀ a : ℕ, 0 < a → ¬ 3 ∣ a → ∃ c : ℝ, 0 < c ∧ ∃ N : ℕ,
      ∀ X : ℕ, N ≤ X → c * (X : ℝ) ≤
        (@Nat.count (fun n => 0 < n ∧ ∃ t : ℕ, collatzStep^[t] n = a)
          (fun _ => Classical.propDecidable _) X : ℝ)) :
    ∀ a : ℕ, 0 < a → ¬ 3 ∣ a → ∃ d N : ℕ, 0 < d ∧
      ∀ X : ℕ, N ≤ X → X ≤ d * hitCount a X := by
  intro a ha hthree
  obtain ⟨c, hc, N, hbound⟩ := h a ha hthree
  obtain ⟨d, hd, hdX⟩ := exists_nat_multiplier (f := hitCount a) hc (N := N)
    (fun X hX => by simpa only [count_positive_eq_hitCount ha] using hbound X hX)
  exact ⟨d, N, hd, hdX⟩

/-- The all-cutoffs bound implies its dyadic restriction for targets congruent
to five modulo six, the exact mathematical content of `R3.H2.R1.H3`. -/
theorem dyadic_cutoffs_of_all_cutoffs
    (h : ∀ a : ℕ, 0 < a → ¬ 3 ∣ a → ∃ d N : ℕ, 0 < d ∧
      ∀ X : ℕ, N ≤ X → X ≤ d * hitCount a X) :
    ∀ b : ℕ, b % 6 = 5 → ∃ d k₀ : ℕ, 0 < d ∧
      ∀ k : ℕ, k₀ ≤ k → 2 ^ k ≤ d * hitCount b (2 ^ k) := by
  intro b hb
  have hbpos : 0 < b := by omega
  have hthree : ¬ 3 ∣ b := by
    intro hdvd
    have hmod := Nat.mod_eq_zero_of_dvd hdvd
    omega
  obtain ⟨d, N, hd, hbound⟩ := h b hbpos hthree
  exact ⟨d, N, hd, fun k hk => hbound (2 ^ k) (hk.trans (Nat.lt_two_pow_self).le)⟩

end CollatzDensityBridge
