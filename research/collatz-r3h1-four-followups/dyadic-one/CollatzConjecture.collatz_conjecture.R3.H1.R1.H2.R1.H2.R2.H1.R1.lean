import OMAReductions.R_CollatzConjecture_collatz_conjecture_R3_H1_R1_H2_R1_H2_R2

-- Credit: @ilakkmanoharan
-- Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA
-- ORCID 0009-0008-8073-5416. OpenAI Codex assisted with formalization.

namespace OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R1_H2_R1_H2_R2_H1_R1

open CollatzConjecture Classical

/-- The even-index lane with the directly contracting class removed. -/
def H1 : Prop :=
  ∀ d : ℕ, 0 < d → ∃ K₀ : ℕ, ∀ K : ℕ, K₀ ≤ K →
    d * ((Finset.range (2 ^ K)).filter (fun j =>
      j % 8 ≠ 6 ∧ ∀ t : ℕ, collatzStep^[t] (6 * j + 1) ≠ 1)).card ≤ 2 ^ K

/-- The odd-index lane with the directly contracting class removed. -/
def H2 : Prop :=
  ∀ d : ℕ, 0 < d → ∃ K₀ : ℕ, ∀ K : ℕ, K₀ ≤ K →
    d * ((Finset.range (2 ^ K)).filter (fun j =>
      j % 8 ≠ 0 ∧ ∀ t : ℕ, collatzStep^[t] (6 * j + 5) ≠ 1)).card ≤ 2 ^ K

private lemma affine_even {n m : ℕ} (h : n = 2 * m) : collatzStep n = m := by
  subst n
  have he : Even (2 * m) := ⟨m, by omega⟩
  simp [collatzStep, he]

private lemma affine_odd {n m : ℕ} (hpar : n % 2 = 1) (hval : 3 * n + 1 = m) :
    collatzStep n = m := by
  have ho : ¬ Even n := by
    rw [Nat.even_iff]
    omega
  simpa only [collatzStep, if_neg ho] using hval

lemma return_mod_four_one (j : ℕ) :
    collatzStep^[2] (3 * (4 * j + 1) + 1) = 3 * j + 1 := by
  rw [show 3 * (4 * j + 1) + 1 = 12 * j + 4 by omega]
  have s₁ : collatzStep (12 * j + 4) = 6 * j + 2 := affine_even (by omega)
  have s₂ : collatzStep (6 * j + 2) = 3 * j + 1 := affine_even (by omega)
  simp only [Function.iterate_succ_apply, Function.iterate_zero_apply, s₁, s₂]

lemma return_mod_sixteen_twelve (j : ℕ) :
    collatzStep^[5] (3 * (16 * j + 12) + 1) = 3 * (3 * j + 2) + 1 := by
  rw [show 3 * (16 * j + 12) + 1 = 48 * j + 37 by omega]
  have s₁ : collatzStep (48 * j + 37) = 144 * j + 112 := affine_odd (by omega) (by omega)
  have s₂ : collatzStep (144 * j + 112) = 72 * j + 56 := affine_even (by omega)
  have s₃ : collatzStep (72 * j + 56) = 36 * j + 28 := affine_even (by omega)
  have s₄ : collatzStep (36 * j + 28) = 18 * j + 14 := affine_even (by omega)
  have s₅ : collatzStep (18 * j + 14) = 3 * (3 * j + 2) + 1 := affine_even (by omega)
  simp only [Function.iterate_succ_apply, Function.iterate_zero_apply, s₁, s₂, s₃, s₄, s₅]

lemma return_mod_thirty_two_three (j : ℕ) :
    collatzStep^[6] (3 * (32 * j + 3) + 1) = 3 * (3 * j) + 1 := by
  rw [show 3 * (32 * j + 3) + 1 = 96 * j + 10 by omega]
  have s₁ : collatzStep (96 * j + 10) = 48 * j + 5 := affine_even (by omega)
  have s₂ : collatzStep (48 * j + 5) = 144 * j + 16 := affine_odd (by omega) (by omega)
  have s₃ : collatzStep (144 * j + 16) = 72 * j + 8 := affine_even (by omega)
  have s₄ : collatzStep (72 * j + 8) = 36 * j + 4 := affine_even (by omega)
  have s₅ : collatzStep (36 * j + 4) = 18 * j + 2 := affine_even (by omega)
  have s₆ : collatzStep (18 * j + 2) = 3 * (3 * j) + 1 := affine_even (by omega)
  simp only [Function.iterate_succ_apply, Function.iterate_zero_apply, s₁, s₂, s₃, s₄, s₅, s₆]

private lemma bad_of_iterate {x y i : ℕ} (h : collatzStep^[i] x = y)
    (hx : ∀ t : ℕ, collatzStep^[t] x ≠ 1) : ∀ t : ℕ, collatzStep^[t] y ≠ 1 := by
  intro t ht
  exact hx (t + i) (by simpa only [Function.iterate_add_apply, h] using ht)

lemma bad_count_recurrence (K : ℕ) :
    ((Finset.range (2 ^ (K + 3))).filter
      (fun j => ∀ t : ℕ, collatzStep^[t] (3 * j + 1) ≠ 1)).card ≤
    2 * ((Finset.range (2 ^ (K + 1))).filter
      (fun j => ∀ t : ℕ, collatzStep^[t] (3 * j + 1) ≠ 1)).card +
    ((Finset.range (2 ^ K)).filter
      (fun j => ∀ t : ℕ, collatzStep^[t] (3 * j + 1) ≠ 1)).card +
    ((Finset.range (2 ^ (K + 2))).filter (fun j =>
      j % 8 ≠ 6 ∧ ∀ t : ℕ, collatzStep^[t] (6 * j + 1) ≠ 1)).card +
    ((Finset.range (2 ^ (K + 1))).filter (fun j =>
      j % 8 ≠ 0 ∧ ∀ t : ℕ, collatzStep^[t] (6 * j + 5) ≠ 1)).card := by
  let bad (j : ℕ) : Prop := ∀ t : ℕ, collatzStep^[t] (3 * j + 1) ≠ 1
  let lane (k : ℕ) := (Finset.range (2 ^ k)).filter bad
  let E := (Finset.range (2 ^ (K + 2))).filter (fun j =>
    j % 8 ≠ 6 ∧ ∀ t : ℕ, collatzStep^[t] (6 * j + 1) ≠ 1)
  let O := (Finset.range (2 ^ (K + 1))).filter (fun j =>
    j % 8 ≠ 0 ∧ ∀ t : ℕ, collatzStep^[t] (6 * j + 5) ≠ 1)
  let A := (lane (K + 1)).image (fun j => 4 * j + 1)
  let B := (lane (K + 1)).image (fun j => 16 * ((j - 2) / 3) + 12)
  let C := (lane K).image (fun j => 32 * (j / 3) + 3)
  let P := E.image (fun j => 2 * j)
  let Q := O.image (fun j => 4 * j + 3)
  have p₁ : (2 : ℕ) ^ (K + 1) = 2 ^ K * 2 := pow_succ _ _
  have p₂ : (2 : ℕ) ^ (K + 2) = 2 ^ (K + 1) * 2 := pow_succ _ _
  have p₃ : (2 : ℕ) ^ (K + 3) = 2 ^ (K + 2) * 2 := pow_succ _ _
  have hcover : lane (K + 3) ⊆ A ∪ (B ∪ (C ∪ (P ∪ Q))) := by
    intro m hm
    have hmem : m ∈ (Finset.range (2 ^ (K + 3))).filter bad := hm
    obtain ⟨hmrange, hmbad⟩ := Finset.mem_filter.mp hmem
    have hmlt := Finset.mem_range.mp hmrange
    by_cases hEven : m % 2 = 0
    · let j := m / 2
      have hmj : m = 2 * j := by dsimp [j]; omega
      by_cases hjclass : j % 8 = 6
      · let r := j / 8
        have hjr : j = 8 * r + 6 := by dsimp [r]; omega
        have hmr : m = 16 * r + 12 := by omega
        have hlt : 3 * r + 2 < 2 ^ (K + 1) := by omega
        have hret : collatzStep^[5] (3 * m + 1) = 3 * (3 * r + 2) + 1 := by
          simpa only [hmr] using return_mod_sixteen_twelve r
        have hBmem : m ∈ B := Finset.mem_image.mpr
          ⟨3 * r + 2, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hlt, bad_of_iterate hret hmbad⟩, by omega⟩
        exact Finset.mem_union_right _ (Finset.mem_union_left _ hBmem)
      · have hlt : j < 2 ^ (K + 2) := by omega
        have hbad : ∀ t : ℕ, collatzStep^[t] (6 * j + 1) ≠ 1 := by
          have heq : 3 * m + 1 = 6 * j + 1 := by omega
          simpa only [bad, heq] using hmbad
        have hPmem : m ∈ P := Finset.mem_image.mpr
          ⟨j, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hlt, hjclass, hbad⟩, hmj.symm⟩
        exact Finset.mem_union_right _ (Finset.mem_union_right _
          (Finset.mem_union_right _ (Finset.mem_union_left _ hPmem)))
    · let j := m / 4
      by_cases hmclass : m % 4 = 1
      · have hmj : m = 4 * j + 1 := by dsimp [j]; omega
        have hlt : j < 2 ^ (K + 1) := by omega
        have hret : collatzStep^[2] (3 * m + 1) = 3 * j + 1 := by
          simpa only [hmj] using return_mod_four_one j
        have hAmem : m ∈ A := Finset.mem_image.mpr
          ⟨j, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hlt, bad_of_iterate hret hmbad⟩, hmj.symm⟩
        exact Finset.mem_union_left _ hAmem
      · have hmj : m = 4 * j + 3 := by dsimp [j]; omega
        by_cases hjclass : j % 8 = 0
        · let r := j / 8
          have hjr : j = 8 * r := by dsimp [r]; omega
          have hmr : m = 32 * r + 3 := by omega
          have hlt : 3 * r < 2 ^ K := by omega
          have hret : collatzStep^[6] (3 * m + 1) = 3 * (3 * r) + 1 := by
            simpa only [hmr] using return_mod_thirty_two_three r
          have hCmem : m ∈ C := Finset.mem_image.mpr
            ⟨3 * r, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hlt, bad_of_iterate hret hmbad⟩, by omega⟩
          exact Finset.mem_union_right _ (Finset.mem_union_right _ (Finset.mem_union_left _ hCmem))
        · have hlt : j < 2 ^ (K + 1) := by omega
          have hstep : collatzStep (3 * m + 1) = 6 * j + 5 := affine_even (by omega)
          have hbad : ∀ t : ℕ, collatzStep^[t] (6 * j + 5) ≠ 1 :=
            bad_of_iterate (i := 1) (by simpa only [Function.iterate_one] using hstep) hmbad
          have hQmem : m ∈ Q := Finset.mem_image.mpr
            ⟨j, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hlt, hjclass, hbad⟩, hmj.symm⟩
          exact Finset.mem_union_right _ (Finset.mem_union_right _
            (Finset.mem_union_right _ (Finset.mem_union_right _ hQmem)))
  have hCoverCard := Finset.card_le_card hcover
  have hA : A.card ≤ (lane (K + 1)).card := Finset.card_image_le
  have hB : B.card ≤ (lane (K + 1)).card := Finset.card_image_le
  have hC : C.card ≤ (lane K).card := Finset.card_image_le
  have hP : P.card ≤ E.card := Finset.card_image_le
  have hQ : Q.card ≤ O.card := Finset.card_image_le
  have hs₁ := Finset.card_union_le A (B ∪ (C ∪ (P ∪ Q)))
  have hs₂ := Finset.card_union_le B (C ∪ (P ∪ Q))
  have hs₃ := Finset.card_union_le C (P ∪ Q)
  have hs₄ := Finset.card_union_le P Q
  change (lane (K + 3)).card ≤
    2 * (lane (K + 1)).card + (lane K).card + E.card + O.card
  omega

private lemma dyadic_contract {F E O : ℕ → ℕ}
    (hF : ∀ K : ℕ, F K ≤ 2 ^ K)
    (hrec : ∀ K : ℕ, F (K + 3) ≤ 2 * F (K + 1) + F K + E (K + 2) + O (K + 1))
    (hE : ∀ d : ℕ, 0 < d → ∃ L : ℕ, ∀ K : ℕ, L ≤ K → d * E K ≤ 2 ^ K)
    (hO : ∀ d : ℕ, 0 < d → ∃ L : ℕ, ∀ K : ℕ, L ≤ K → d * O K ≤ 2 ^ K) :
    ∀ d : ℕ, 0 < d → ∃ L : ℕ, ∀ K : ℕ, L ≤ K → d * F K ≤ 2 ^ K := by
  intro d hd
  let D := 2 * d
  have hp : 0 < 6 * D := by dsimp [D]; omega
  obtain ⟨Le, he⟩ := hE (6 * D) hp
  obtain ⟨Lo, ho⟩ := hO (6 * D) hp
  let Q (r : ℕ) : Prop := ∃ L : ℕ, ∀ K : ℕ, L ≤ K → D * F K ≤ (r + 2) * 2 ^ K
  have shrink (r : ℕ) (h : Q (r + 1)) : Q r := by
    obtain ⟨L, hL⟩ := h
    refine ⟨max L (max Le Lo) + 3, ?_⟩
    intro N hN
    let K := N - 3
    have hNK : N = K + 3 := by dsimp [K]; omega
    have hMax : max L (max Le Lo) ≤ K := by dsimp [K]; omega
    have hLK : L ≤ K := (le_max_left _ _).trans hMax
    have hTail : max Le Lo ≤ K := (le_max_right _ _).trans hMax
    have hEK : Le ≤ K := (le_max_left _ _).trans hTail
    have hOK : Lo ≤ K := (le_max_right _ _).trans hTail
    have p₁ : (2 : ℕ) ^ (K + 1) = 2 ^ K * 2 := pow_succ _ _
    have p₂ : (2 : ℕ) ^ (K + 2) = 2 ^ (K + 1) * 2 := pow_succ _ _
    have p₃ : (2 : ℕ) ^ (K + 3) = 2 ^ (K + 2) * 2 := pow_succ _ _
    have he' := he (K + 2) (by omega)
    have ho' := ho (K + 1) (by omega)
    have herror₆ : 6 * (D * E (K + 2) + D * O (K + 1)) ≤ 6 * 2 ^ K := calc
      _ = (6 * D) * E (K + 2) + (6 * D) * O (K + 1) := by ring
      _ ≤ 2 ^ (K + 2) + 2 ^ (K + 1) := Nat.add_le_add he' ho'
      _ = _ := by rw [p₂, p₁]; ring
    have herror : D * E (K + 2) + D * O (K + 1) ≤ 2 ^ K := by omega
    have hF₁ := hL (K + 1) (by omega)
    have hF₀ := hL K hLK
    have hrecN : F N ≤ 2 * F (K + 1) + F K + E (K + 2) + O (K + 1) := by
      rw [hNK]
      exact hrec K
    apply Nat.le_trans (Nat.mul_le_mul_left D hrecN)
    calc
      _ = 2 * (D * F (K + 1)) + D * F K + (D * E (K + 2) + D * O (K + 1)) := by ring
      _ ≤ 2 * ((r + 1 + 2) * 2 ^ (K + 1)) + (r + 1 + 2) * 2 ^ K + 2 ^ K := by omega
      _ = (5 * r + 16) * 2 ^ K := by rw [p₁]; ring
      _ ≤ (8 * r + 16) * 2 ^ K := Nat.mul_le_mul_right _ (by omega)
      _ = (r + 2) * 2 ^ N := by rw [hNK, p₃, p₂, p₁]; ring
  have toZero (r : ℕ) : Q r → Q 0 := by
    induction r with
    | zero => exact id
    | succ r ih => exact fun h => ih (shrink r h)
  have initial : Q D := by
    refine ⟨0, fun K _ => ?_⟩
    calc
      D * F K ≤ D * 2 ^ K := Nat.mul_le_mul_left _ (hF K)
      _ ≤ (D + 2) * 2 ^ K := Nat.mul_le_mul_right _ (by omega)
  obtain ⟨L, hL⟩ := toZero D initial
  refine ⟨L, fun K hK => ?_⟩
  have htwo : 2 * (d * F K) ≤ 2 * 2 ^ K := by
    simpa only [D, Nat.mul_assoc, Nat.zero_add] using hL K hK
  omega

theorem main : H1 → H2 →
    OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R1_H2_R1_H2_R2.H1 := by
  intro hE hO
  exact dyadic_contract
    (F := fun K => ((Finset.range (2 ^ K)).filter
      (fun j => ∀ t : ℕ, collatzStep^[t] (3 * j + 1) ≠ 1)).card)
    (E := fun K => ((Finset.range (2 ^ K)).filter (fun j =>
      j % 8 ≠ 6 ∧ ∀ t : ℕ, collatzStep^[t] (6 * j + 1) ≠ 1)).card)
    (O := fun K => ((Finset.range (2 ^ K)).filter (fun j =>
      j % 8 ≠ 0 ∧ ∀ t : ℕ, collatzStep^[t] (6 * j + 5) ≠ 1)).card)
    (fun _ => le_trans (Finset.card_le_card (Finset.filter_subset _ _)) (by simp))
    bad_count_recurrence hE hO

end OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R1_H2_R1_H2_R2_H1_R1
