import Mathlib

/-!
# From logarithmic-time odd-start counts to odd-index predecessor density

Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA.
ORCID: https://orcid.org/0009-0008-8073-5416. OpenAI Codex assisted the formalization.

The bridge applies to the ordinary-clock component of Axiom Math's
`positive_density_collatz_and_collatzAccel_reaches_of_not_three_dvd`.
-/

namespace CollatzDensityBridge

open Classical

/-- The map `n ↦ n / 2` is injective on the odd starts in a finite source filter. -/
theorem card_filter_odd_le_card_filter_odd_index
    (P Q : ℕ → Prop) [DecidablePred P] [DecidablePred Q] (X : ℕ)
    (h : ∀ n, P n → Odd n ∧ Q n) :
    ((Finset.range X).filter P).card ≤
      ((Finset.range X).filter (fun k => Q (2 * k + 1))).card := by
  apply Finset.card_le_card_of_injOn (fun n : ℕ => n / 2)
  · intro n hn
    have hn' : n ∈ (Finset.range X).filter P := hn
    obtain ⟨hnX, hnP⟩ := Finset.mem_filter.mp hn'
    obtain ⟨hnOdd, hnQ⟩ := h n hnP
    have hnmod := Nat.odd_iff.mp hnOdd
    have hrepr : 2 * (n / 2) + 1 = n := by omega
    have hnlt := Finset.mem_range.mp hnX
    show n / 2 ∈ (Finset.range X).filter (fun k => Q (2 * k + 1))
    refine Finset.mem_filter.mpr ⟨Finset.mem_range.mpr ?_, ?_⟩
    · omega
    · simpa only [hrepr] using hnQ
  · intro n hn m hm heq
    have hn' : n ∈ (Finset.range X).filter P := hn
    have hm' : m ∈ (Finset.range X).filter P := hm
    have hnmod := Nat.odd_iff.mp (h n (Finset.mem_filter.mp hn').2).1
    have hmmod := Nat.odd_iff.mp (h m (Finset.mem_filter.mp hm').2).1
    change n / 2 = m / 2 at heq
    omega

/-- A positive real floor lower bound gives an eventual natural multiplier bound. -/
theorem eventually_le_mul_of_floor_le (count : ℕ → ℕ) (c : ℝ) (hc : 0 < c) (N₀ : ℕ)
    (hCount : ∀ X : ℕ, N₀ ≤ X → ⌊c * (X : ℝ)⌋₊ ≤ count X) :
    ∃ d N : ℕ, 0 < d ∧ ∀ X : ℕ, N ≤ X → X ≤ d * count X := by
  obtain ⟨d, hd⟩ := exists_nat_gt (2 / c)
  have hdc : 2 < (d : ℝ) * c := (div_lt_iff₀ hc).mp hd
  have hdpos : 0 < d := by
    by_contra! hzero
    have hd0 : d = 0 := by omega
    norm_num [hd0] at hdc
  refine ⟨d, max d N₀, hdpos, ?_⟩
  intro X hX
  have hdX : (d : ℝ) ≤ X := by
    exact_mod_cast (le_max_left d N₀).trans hX
  have hcX : 2 ≤ c * (X : ℝ) := by
    calc
      2 ≤ (d : ℝ) * c := hdc.le
      _ = c * (d : ℝ) := mul_comm _ _
      _ ≤ c * (X : ℝ) := mul_le_mul_of_nonneg_left hdX hc.le
  have hFloor : (⌊c * (X : ℝ)⌋₊ : ℝ) ≤ (count X : ℝ) := by
    exact_mod_cast hCount X ((le_max_right d N₀).trans hX)
  have hFloor' : c * (X : ℝ) < (count X : ℝ) + 1 :=
    (Nat.lt_floor_add_one _).trans_le (by linarith only [hFloor])
  have hCount' : c * (X : ℝ) / 2 ≤ (count X : ℝ) := by
    linarith only [hcX, hFloor']
  have hFactor : 1 ≤ (d : ℝ) * c / 2 := by
    linarith only [hdc]
  have hConclusion : (X : ℝ) ≤ (d : ℝ) * (count X : ℝ) := by
    calc
      (X : ℝ) = 1 * (X : ℝ) := (one_mul _).symm
      _ ≤ ((d : ℝ) * c / 2) * (X : ℝ) := mul_le_mul_of_nonneg_right hFactor (by positivity)
      _ = (d : ℝ) * (c * (X : ℝ) / 2) := by ring
      _ ≤ (d : ℝ) * (count X : ℝ) := mul_le_mul_of_nonneg_left hCount' (by positivity)
  exact_mod_cast hConclusion

/-- Drop the time cap and any additional predicate, then count odd seeds by index. -/
theorem odd_index_density_of_bounded_odd_count
    (f : ℕ → ℕ) (a : ℕ) (budget : ℕ → ℕ) (extra : ℕ → Prop)
    (c : ℝ) (hc : 0 < c) (N₀ : ℕ)
    (h : ∀ X : ℕ, N₀ ≤ X → ⌊c * (X : ℝ)⌋₊ ≤
      ((Finset.range X).filter (fun n =>
        Odd n ∧ (∃ t ≤ budget n, f^[t] n = a) ∧ extra n)).card) :
    ∃ d N : ℕ, 0 < d ∧ ∀ X : ℕ, N ≤ X →
      X ≤ d * ((Finset.range X).filter (fun k => ∃ t : ℕ, f^[t] (2 * k + 1) = a)).card := by
  refine eventually_le_mul_of_floor_le
    (fun X => ((Finset.range X).filter (fun k => ∃ t : ℕ, f^[t] (2 * k + 1) = a)).card)
    c hc N₀ ?_
  intro X hX
  refine (h X hX).trans (card_filter_odd_le_card_filter_odd_index
    (fun n => Odd n ∧ (∃ t ≤ budget n, f^[t] n = a) ∧ extra n)
    (fun n => ∃ t : ℕ, f^[t] n = a) X ?_)
  rintro n ⟨hn, ⟨t, _, ht⟩, _⟩
  exact ⟨hn, t, ht⟩

end CollatzDensityBridge

#print axioms CollatzDensityBridge.card_filter_odd_le_card_filter_odd_index
#print axioms CollatzDensityBridge.eventually_le_mul_of_floor_le
#print axioms CollatzDensityBridge.odd_index_density_of_bounded_odd_count
