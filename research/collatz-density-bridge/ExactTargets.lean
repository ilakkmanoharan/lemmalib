import OMAReductions.R_CollatzConjecture_collatz_conjecture_R3_H2_R1
import OMAReductions.R_CollatzConjecture_collatz_conjecture_R3_H2_R2
import DensityBridge
import OddCount

/-!
# Bridges to the exact merged Left to Solve declarations

Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA.
ORCID: 0009-0008-8073-5416. OpenAI Codex assisted with formalization.
-/

namespace CollatzDensityBridge

open CollatzConjecture
open Classical

/-- The finite-count statement of Lech Mazur's predecessor-density theorem,
using the same ordinary step as the registered reduction. -/
def RealPredecessorDensity : Prop :=
  ∀ a : ℕ, 0 < a → ¬ 3 ∣ a → ∃ c : ℝ, 0 < c ∧ ∃ N : ℕ,
    ∀ X : ℕ, N ≤ X → c * (X : ℝ) ≤
      (@Nat.count (fun n => 0 < n ∧ ∃ t : ℕ, collatzStep^[t] n = a)
        (fun _ => Classical.propDecidable _) X : ℝ)

theorem registered_predecessor_density (h : RealPredecessorDensity) :
    OMA.R_CollatzConjecture_collatz_conjecture_R3.H2 := by
  simpa only [OMA.R_CollatzConjecture_collatz_conjecture_R3.H2, hitCount] using
    all_cutoffs_of_real_density h

theorem registered_dyadic_density (h : RealPredecessorDensity) :
    OMA.R_CollatzConjecture_collatz_conjecture_R3_H2_R1.H3 := by
  simpa only [OMA.R_CollatzConjecture_collatz_conjecture_R3_H2_R1.H3, hitCount] using
    dyadic_cutoffs_of_all_cutoffs (all_cutoffs_of_real_density h)

/-- Lau's ordinary-map parity test agrees with the Formal Conjectures map. -/
theorem mod_two_step_eq_collatzStep :
    (fun n : ℕ => if n % 2 = 0 then n / 2 else 3 * n + 1) = collatzStep := by
  funext n
  simp only [collatzStep, Nat.even_iff]

/-- The floor-count input obtained by retaining the ordinary component of
Kenny Lau's theorem. The budget and extra predicate may depend on the target. -/
def BoundedOddDensity : Prop :=
  ∀ a : ℕ, 0 < a → ¬ 3 ∣ a → ∃ (c : ℝ) (budget : ℕ → ℕ) (extra : ℕ → Prop) (N₀ : ℕ),
    0 < c ∧ ∀ X : ℕ, N₀ ≤ X → ⌊c * (X : ℝ)⌋₊ ≤ ((Finset.range X).filter (fun n =>
      Odd n ∧ (∃ t ≤ budget n, collatzStep^[t] n = a) ∧ extra n)).card

theorem registered_odd_index_density (h : BoundedOddDensity) :
    OMA.R_CollatzConjecture_collatz_conjecture_R3_H2_R2.H2 := by
  intro b hb
  have hbpos : 0 < b := by omega
  have hthree : ¬ 3 ∣ b := by
    intro hdvd
    have hmod := Nat.mod_eq_zero_of_dvd hdvd
    omega
  obtain ⟨c, budget, extra, N₀, hc, hcount⟩ := h b hbpos hthree
  exact odd_index_density_of_bounded_odd_count collatzStep b budget extra c hc N₀ hcount

/-- The convergence claim left over in R3.H1 implies and is implied by the
exact original target once the published density input is supplied. -/
theorem registered_near_universal_iff_collatz (h : RealPredecessorDensity) :
    OMA.R_CollatzConjecture_collatz_conjecture_R3.H1 ↔
      (∀ n : ℕ, 0 < n → ∃ t : ℕ, collatzStep^[t] n = 1) := by
  constructor
  · intro hnear
    exact OMA.R_CollatzConjecture_collatz_conjecture_R3.main hnear
      (registered_predecessor_density h)
  · intro hcollatz d N _
    let X := max N (d + 1)
    let missed := (Finset.range X).filter (fun n => ¬ ∃ t : ℕ, collatzStep^[t] n = 1)
    have hsub : missed ⊆ ({0} : Finset ℕ) := by
      intro n hn
      have hn_mem : n ∈ (Finset.range X).filter (fun n => ¬ ∃ t : ℕ, collatzStep^[t] n = 1) := hn
      have hmiss := (Finset.mem_filter.mp hn_mem).2
      have hn0 : n = 0 := by
        by_contra hne
        exact hmiss (hcollatz n (Nat.pos_of_ne_zero hne))
      simp [hn0]
    have hcard : missed.card ≤ 1 := by simpa using Finset.card_le_card hsub
    refine ⟨X, 1, le_max_left _ _, Nat.one_pos, ?_⟩
    change d * missed.card < X
    calc
      d * missed.card ≤ d * 1 := Nat.mul_le_mul_left d hcard
      _ < d + 1 := by omega
      _ ≤ X := le_max_right _ _

end CollatzDensityBridge

#print axioms CollatzDensityBridge.exists_nat_multiplier
#print axioms CollatzDensityBridge.count_positive_eq_hitCount
#print axioms CollatzDensityBridge.all_cutoffs_of_real_density
#print axioms CollatzDensityBridge.dyadic_cutoffs_of_all_cutoffs
#print axioms CollatzDensityBridge.registered_predecessor_density
#print axioms CollatzDensityBridge.registered_dyadic_density
#print axioms CollatzDensityBridge.mod_two_step_eq_collatzStep
#print axioms CollatzDensityBridge.registered_odd_index_density
#print axioms CollatzDensityBridge.registered_near_universal_iff_collatz
