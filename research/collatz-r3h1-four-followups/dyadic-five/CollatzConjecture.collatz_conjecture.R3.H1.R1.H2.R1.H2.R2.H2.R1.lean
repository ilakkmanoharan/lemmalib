import OMAReductions.R_CollatzConjecture_collatz_conjecture_R3_H1_R1_H2_R1_H2_R2

-- Credit: @ilakkmanoharan
-- Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA
-- ORCID 0009-0008-8073-5416. OpenAI Codex assisted with formalization.

namespace OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R1_H2_R1_H2_R2_H2_R1

open CollatzConjecture Classical

/-- The dyadic bad-start estimate after the even index makes two halvings. -/
def H1 : Prop :=
  ∀ d : ℕ, 0 < d → ∃ K₀ : ℕ, ∀ K : ℕ, K₀ ≤ K →
    d * ((Finset.range (2 ^ K)).filter
      (fun q => ∀ t : ℕ, collatzStep^[t] (9 * q + 4) ≠ 1)).card ≤ 2 ^ K

/-- The dyadic bad-start estimate after the odd index makes two odd steps. -/
def H2 : Prop :=
  ∀ d : ℕ, 0 < d → ∃ K₀ : ℕ, ∀ K : ℕ, K₀ ≤ K →
    d * ((Finset.range (2 ^ K)).filter
      (fun q => ∀ t : ℕ, collatzStep^[t] (27 * q + 26) ≠ 1)).card ≤ 2 ^ K

lemma step_even_eq {x y : ℕ} (h : x = 2 * y) : collatzStep x = y := by
  subst x
  have hEven : Even (2 * y) := ⟨y, by omega⟩
  simp [collatzStep, hEven]

lemma step_odd_eq {x y : ℕ} (hp : x % 2 = 1) (hy : 3 * x + 1 = y) :
    collatzStep x = y := by
  have hOdd : ¬ Even x := by
    rw [Nat.even_iff]
    omega
  simpa only [collatzStep, if_neg hOdd] using hy

lemma even_index_lands (q : ℕ) : collatzStep^[3] (6 * (2 * q) + 5) = 9 * q + 4 := by
  have h₁ : collatzStep (6 * (2 * q) + 5) = 36 * q + 16 := step_odd_eq (by omega) (by omega)
  have h₂ : collatzStep (36 * q + 16) = 18 * q + 8 := step_even_eq (by omega)
  have h₃ : collatzStep (18 * q + 8) = 9 * q + 4 := step_even_eq (by omega)
  simp only [Function.iterate_succ_apply, Function.iterate_zero_apply, h₁, h₂, h₃]

lemma odd_index_lands (q : ℕ) : collatzStep^[4] (6 * (2 * q + 1) + 5) = 27 * q + 26 := by
  have h₁ : collatzStep (6 * (2 * q + 1) + 5) = 36 * q + 34 := step_odd_eq (by omega) (by omega)
  have h₂ : collatzStep (36 * q + 34) = 18 * q + 17 := step_even_eq (by omega)
  have h₃ : collatzStep (18 * q + 17) = 54 * q + 52 := step_odd_eq (by omega) (by omega)
  have h₄ : collatzStep (54 * q + 52) = 27 * q + 26 := step_even_eq (by omega)
  simp only [Function.iterate_succ_apply, Function.iterate_zero_apply, h₁, h₂, h₃, h₄]

theorem main : H1 → H2 → OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R1_H2_R1_H2_R2.H2 := by
  intro hEven hOdd d hd
  obtain ⟨L₁, h₁⟩ := hEven d hd
  obtain ⟨L₂, h₂⟩ := hOdd d hd
  refine ⟨max L₁ L₂ + 1, ?_⟩
  intro K hK
  cases K with
  | zero => omega
  | succ L =>
    have hL : max L₁ L₂ ≤ L := by omega
    let evenBad := (Finset.range (2 ^ L)).filter
      (fun q => ∀ t : ℕ, collatzStep^[t] (9 * q + 4) ≠ 1)
    let oddBad := (Finset.range (2 ^ L)).filter
      (fun q => ∀ t : ℕ, collatzStep^[t] (27 * q + 26) ≠ 1)
    let bad := (Finset.range (2 ^ (L + 1))).filter
      (fun m => ∀ t : ℕ, collatzStep^[t] (6 * m + 5) ≠ 1)
    have hcover : bad ⊆ evenBad.image (fun q => 2 * q) ∪ oddBad.image (fun q => 2 * q + 1) := by
      intro m hm
      have hm' : m ∈ (Finset.range (2 ^ (L + 1))).filter
          (fun m => ∀ t : ℕ, collatzStep^[t] (6 * m + 5) ≠ 1) := hm
      obtain ⟨hmRange, hmBad⟩ := Finset.mem_filter.mp hm'
      have hmBound : m < 2 ^ L * 2 := by
        simpa only [pow_succ] using Finset.mem_range.mp hmRange
      let q := m / 2
      have hq : q ∈ Finset.range (2 ^ L) := Finset.mem_range.mpr (by dsimp [q]; omega)
      by_cases hp : m % 2 = 0
      · have hmEq : m = 2 * q := by dsimp [q]; omega
        have hBad (t : ℕ) : collatzStep^[t] (9 * q + 4) ≠ 1 := by
          intro ht
          apply hmBad (t + 3)
          simpa only [hmEq, Function.iterate_add_apply, even_index_lands] using ht
        exact Finset.mem_union_left _ (Finset.mem_image.mpr ⟨q, Finset.mem_filter.mpr ⟨hq, hBad⟩, hmEq.symm⟩)
      · have hmEq : m = 2 * q + 1 := by dsimp [q]; omega
        have hBad (t : ℕ) : collatzStep^[t] (27 * q + 26) ≠ 1 := by
          intro ht
          apply hmBad (t + 4)
          simpa only [hmEq, Function.iterate_add_apply, odd_index_lands] using ht
        exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨q, Finset.mem_filter.mpr ⟨hq, hBad⟩, hmEq.symm⟩)
    have hcard : bad.card ≤ evenBad.card + oddBad.card :=
      (Finset.card_le_card hcover).trans
        ((Finset.card_union_le _ _).trans (Nat.add_le_add Finset.card_image_le Finset.card_image_le))
    have he : d * evenBad.card ≤ 2 ^ L := h₁ L ((le_max_left _ _).trans hL)
    have ho : d * oddBad.card ≤ 2 ^ L := h₂ L ((le_max_right _ _).trans hL)
    change d * bad.card ≤ 2 ^ (L + 1)
    calc
      _ ≤ d * (evenBad.card + oddBad.card) := Nat.mul_le_mul_left d hcard
      _ = d * evenBad.card + d * oddBad.card := Nat.mul_add _ _ _
      _ ≤ 2 ^ L + 2 ^ L := Nat.add_le_add he ho
      _ = _ := by rw [pow_succ]; omega

end OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R1_H2_R1_H2_R2_H2_R1
