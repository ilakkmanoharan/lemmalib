import OMAReductions.R_CollatzConjecture_collatz_conjecture_R3_H1_R1_H2_R1

-- Credit: @ilakkmanoharan
-- Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA
-- ORCID 0009-0008-8073-5416. OpenAI Codex assisted with formalization.

namespace OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R1_H2_R1_H2_R2

open CollatzConjecture Classical

/-- Eventual vanishing over dyadic prefixes in the lane reached by halving
the original progression when its index is even. -/
def H1 : Prop :=
  ∀ d : ℕ, 0 < d → ∃ K₀ : ℕ, ∀ K : ℕ, K₀ ≤ K →
    d * ((Finset.range (2 ^ K)).filter
      (fun m => ∀ t : ℕ, collatzStep^[t] (3 * m + 1) ≠ 1)).card ≤ 2 ^ K

/-- Eventual vanishing over dyadic prefixes in the odd-index lane of the
original progression. -/
def H2 : Prop :=
  ∀ d : ℕ, 0 < d → ∃ K₀ : ℕ, ∀ K : ℕ, K₀ ≤ K →
    d * ((Finset.range (2 ^ K)).filter
      (fun m => ∀ t : ℕ, collatzStep^[t] (6 * m + 5) ≠ 1)).card ≤ 2 ^ K

theorem main : H1 → H2 → OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R1_H2_R1.H2 := by
  intro hEven hOdd d hd
  have hd8 : 0 < 8 * d := Nat.mul_pos (by decide) hd
  obtain ⟨Ke, hKe⟩ := hEven (8 * d) hd8
  obtain ⟨Ko, hKo⟩ := hOdd (8 * d) hd8
  refine ⟨max Ke Ko, ?_⟩
  intro K hK
  let evenLane := (Finset.range (2 ^ K)).filter
    (fun m => ∀ t : ℕ, collatzStep^[t] (3 * m + 1) ≠ 1)
  let oddLane := (Finset.range (2 ^ K)).filter
    (fun m => ∀ t : ℕ, collatzStep^[t] (6 * m + 5) ≠ 1)
  let bad := (Finset.Ico 25000 (2 ^ K)).filter
    (fun k => ∀ t : ℕ, collatzStep^[t] (3 * k + 2) ≠ 1)
  have hcover : bad ⊆ evenLane.image (fun m => 2 * m) ∪ oddLane.image (fun m => 2 * m + 1) := by
    intro k hk
    have hk' : k ∈ (Finset.Ico 25000 (2 ^ K)).filter
        (fun k => ∀ t : ℕ, collatzStep^[t] (3 * k + 2) ≠ 1) := hk
    obtain ⟨hkrange, hkbad⟩ := Finset.mem_filter.mp hk'
    let m := k / 2
    have hm : m ∈ Finset.range (2 ^ K) :=
      Finset.mem_range.mpr ((Nat.div_le_self k 2).trans_lt (Finset.mem_Ico.mp hkrange).2)
    by_cases he : k % 2 = 0
    · have hkm : k = 2 * m := by dsimp [m]; omega
      have hvalue : 3 * k + 2 = 2 * (3 * m + 1) := by omega
      have hParity : Even (3 * k + 2) := ⟨3 * m + 1, by omega⟩
      have hStep : collatzStep (3 * k + 2) = 3 * m + 1 := by
        rw [collatzStep, if_pos hParity, hvalue]
        omega
      have hmbad (t : ℕ) : collatzStep^[t] (3 * m + 1) ≠ 1 := by
        intro ht
        exact hkbad (t + 1) (by simpa only [Function.iterate_succ_apply, hStep] using ht)
      exact Finset.mem_union_left _ (Finset.mem_image.mpr ⟨m, Finset.mem_filter.mpr ⟨hm, hmbad⟩, hkm.symm⟩)
    · have hkm : k = 2 * m + 1 := by dsimp [m]; omega
      have hvalue : 3 * k + 2 = 6 * m + 5 := by omega
      have hmbad : ∀ t : ℕ, collatzStep^[t] (6 * m + 5) ≠ 1 := by
        simpa only [hvalue] using hkbad
      exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨m, Finset.mem_filter.mpr ⟨hm, hmbad⟩, hkm.symm⟩)
  have hcard : bad.card ≤ evenLane.card + oddLane.card := calc
    _ ≤ (evenLane.image (fun m => 2 * m) ∪ oddLane.image (fun m => 2 * m + 1)).card :=
      Finset.card_le_card hcover
    _ ≤ (evenLane.image (fun m => 2 * m)).card + (oddLane.image (fun m => 2 * m + 1)).card :=
      Finset.card_union_le _ _
    _ ≤ _ := Nat.add_le_add Finset.card_image_le Finset.card_image_le
  have heBound : 8 * d * evenLane.card ≤ 2 ^ K := hKe K ((le_max_left _ _).trans hK)
  have hoBound : 8 * d * oddLane.card ≤ 2 ^ K := hKo K ((le_max_right _ _).trans hK)
  have hdouble : 2 * (4 * d * (evenLane.card + oddLane.card)) ≤ 2 * 2 ^ K := calc
    _ = 8 * d * evenLane.card + 8 * d * oddLane.card := by ring
    _ ≤ 2 ^ K + 2 ^ K := Nat.add_le_add heBound hoBound
    _ = _ := by omega
  have htotal : 4 * d * (evenLane.card + oddLane.card) ≤ 2 ^ K := by omega
  exact (Nat.mul_le_mul_left (4 * d) hcard).trans htotal

end OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R1_H2_R1_H2_R2
