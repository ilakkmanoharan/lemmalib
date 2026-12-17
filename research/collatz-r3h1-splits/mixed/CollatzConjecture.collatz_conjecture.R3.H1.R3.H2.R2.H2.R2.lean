import OMAReductions.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2

-- Credit: @ilakkmanoharan
-- Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA
-- ORCID 0009-0008-8073-5416. OpenAI Codex assisted with formalization.

namespace OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2_H2_R2

open CollatzConjecture Classical
open OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2 (reaches_one_iff_of_coalesce)
open scoped BigOperators

/-- The residual harmonic mismatch bound along even indices. -/
def H1 : Prop :=
  ∃ C : ℝ, ∀ N : ℕ,
    (∑ n ∈ Finset.range N,
      if (1 ≤ n ∧ n % 16 ∈ ([0, 3, 4, 5, 7, 8, 12, 13, 15] : List ℕ) ∧
          ((∃ t : ℕ, collatzStep^[t] n = 1) ↔ (∃ t : ℕ, collatzStep^[t] (n + 1) = 1)) ∧
          ¬ ((∃ t : ℕ, collatzStep^[t] n = 1) ↔ (∃ t : ℕ, collatzStep^[t] (3 * n + 2) = 1))) ∧
         n % 64 ∉ ([7, 24, 39, 47] : List ℕ) ∧ n % 2 = 0
      then (1 : ℝ) / ((n : ℝ) + 1) else 0) ≤ C

/-- The residual harmonic mismatch bound along odd indices. -/
def H2 : Prop :=
  ∃ C : ℝ, ∀ N : ℕ,
    (∑ n ∈ Finset.range N,
      if (1 ≤ n ∧ n % 16 ∈ ([0, 3, 4, 5, 7, 8, 12, 13, 15] : List ℕ) ∧
          ((∃ t : ℕ, collatzStep^[t] n = 1) ↔ (∃ t : ℕ, collatzStep^[t] (n + 1) = 1)) ∧
          ¬ ((∃ t : ℕ, collatzStep^[t] n = 1) ↔ (∃ t : ℕ, collatzStep^[t] (3 * n + 2) = 1))) ∧
         n % 64 ∉ ([7, 24, 39, 47] : List ℕ) ∧ n % 2 = 1
      then (1 : ℝ) / ((n : ℝ) + 1) else 0) ≤ C

-- Finite orbit certificates.

lemma join_affine_even {n m : ℕ} (h : n = 2 * m) : collatzStep n = m := by
  subst n
  have he : Even (2 * m) := ⟨m, by omega⟩
  simp [collatzStep, he]

lemma join_affine_odd {n m : ℕ} (hpar : n % 2 = 1) (hval : 3 * n + 1 = m) :
    collatzStep n = m := by
  have ho : ¬ Even n := by
    rw [Nat.even_iff]
    omega
  simpa only [collatzStep, if_neg ho] using hval
lemma join_mod32_7 (n : ℕ) (hn : n % 32 = 7) :
    collatzStep^[8] n = collatzStep^[7] (3 * n + 2) := by
  let q := n / 32
  have hq : n = 32 * q + 7 := by
    dsimp [q]
    omega
  rw [hq, show 3 * (32 * q + 7) + 2 = 96 * q + 23 by omega]
  have left1 : collatzStep (32 * q + 7) = 96 * q + 22 := join_affine_odd (by omega) (by omega)
  have left2 : collatzStep (96 * q + 22) = 48 * q + 11 := join_affine_even (by omega)
  have left3 : collatzStep (48 * q + 11) = 144 * q + 34 := join_affine_odd (by omega) (by omega)
  have left4 : collatzStep (144 * q + 34) = 72 * q + 17 := join_affine_even (by omega)
  have left5 : collatzStep (72 * q + 17) = 216 * q + 52 := join_affine_odd (by omega) (by omega)
  have left6 : collatzStep (216 * q + 52) = 108 * q + 26 := join_affine_even (by omega)
  have left7 : collatzStep (108 * q + 26) = 54 * q + 13 := join_affine_even (by omega)
  have left8 : collatzStep (54 * q + 13) = 162 * q + 40 := join_affine_odd (by omega) (by omega)
  have right1 : collatzStep (96 * q + 23) = 288 * q + 70 := join_affine_odd (by omega) (by omega)
  have right2 : collatzStep (288 * q + 70) = 144 * q + 35 := join_affine_even (by omega)
  have right3 : collatzStep (144 * q + 35) = 432 * q + 106 := join_affine_odd (by omega) (by omega)
  have right4 : collatzStep (432 * q + 106) = 216 * q + 53 := join_affine_even (by omega)
  have right5 : collatzStep (216 * q + 53) = 648 * q + 160 := join_affine_odd (by omega) (by omega)
  have right6 : collatzStep (648 * q + 160) = 324 * q + 80 := join_affine_even (by omega)
  have right7 : collatzStep (324 * q + 80) = 162 * q + 40 := join_affine_even (by omega)
  simp only [Function.iterate_succ_apply, Function.iterate_zero_apply,
    left1, left2, left3, left4, left5, left6, left7, left8,
    right1, right2, right3, right4, right5, right6, right7]

lemma join_mod64_24 (n : ℕ) (hn : n % 64 = 24) :
    collatzStep^[8] (n + 1) = collatzStep^[7] (3 * n + 2) := by
  let q := n / 64
  have hq : n = 64 * q + 24 := by
    dsimp [q]
    omega
  rw [hq, show 3 * (64 * q + 24) + 2 = 192 * q + 74 by omega]
  rw [show 64 * q + 24 + 1 = 64 * q + 25 by omega]
  have left1 : collatzStep (64 * q + 25) = 192 * q + 76 := join_affine_odd (by omega) (by omega)
  have left2 : collatzStep (192 * q + 76) = 96 * q + 38 := join_affine_even (by omega)
  have left3 : collatzStep (96 * q + 38) = 48 * q + 19 := join_affine_even (by omega)
  have left4 : collatzStep (48 * q + 19) = 144 * q + 58 := join_affine_odd (by omega) (by omega)
  have left5 : collatzStep (144 * q + 58) = 72 * q + 29 := join_affine_even (by omega)
  have left6 : collatzStep (72 * q + 29) = 216 * q + 88 := join_affine_odd (by omega) (by omega)
  have left7 : collatzStep (216 * q + 88) = 108 * q + 44 := join_affine_even (by omega)
  have left8 : collatzStep (108 * q + 44) = 54 * q + 22 := join_affine_even (by omega)
  have right1 : collatzStep (192 * q + 74) = 96 * q + 37 := join_affine_even (by omega)
  have right2 : collatzStep (96 * q + 37) = 288 * q + 112 := join_affine_odd (by omega) (by omega)
  have right3 : collatzStep (288 * q + 112) = 144 * q + 56 := join_affine_even (by omega)
  have right4 : collatzStep (144 * q + 56) = 72 * q + 28 := join_affine_even (by omega)
  have right5 : collatzStep (72 * q + 28) = 36 * q + 14 := join_affine_even (by omega)
  have right6 : collatzStep (36 * q + 14) = 18 * q + 7 := join_affine_even (by omega)
  have right7 : collatzStep (18 * q + 7) = 54 * q + 22 := join_affine_odd (by omega) (by omega)
  simp only [Function.iterate_succ_apply, Function.iterate_zero_apply,
    left1, left2, left3, left4, left5, left6, left7, left8,
    right1, right2, right3, right4, right5, right6, right7]

lemma join_mod64_47 (n : ℕ) (hn : n % 64 = 47) :
    collatzStep^[10] n = collatzStep^[9] (3 * n + 2) := by
  let q := n / 64
  have hq : n = 64 * q + 47 := by
    dsimp [q]
    omega
  rw [hq, show 3 * (64 * q + 47) + 2 = 192 * q + 143 by omega]
  have left1 : collatzStep (64 * q + 47) = 192 * q + 142 := join_affine_odd (by omega) (by omega)
  have left2 : collatzStep (192 * q + 142) = 96 * q + 71 := join_affine_even (by omega)
  have left3 : collatzStep (96 * q + 71) = 288 * q + 214 := join_affine_odd (by omega) (by omega)
  have left4 : collatzStep (288 * q + 214) = 144 * q + 107 := join_affine_even (by omega)
  have left5 : collatzStep (144 * q + 107) = 432 * q + 322 := join_affine_odd (by omega) (by omega)
  have left6 : collatzStep (432 * q + 322) = 216 * q + 161 := join_affine_even (by omega)
  have left7 : collatzStep (216 * q + 161) = 648 * q + 484 := join_affine_odd (by omega) (by omega)
  have left8 : collatzStep (648 * q + 484) = 324 * q + 242 := join_affine_even (by omega)
  have left9 : collatzStep (324 * q + 242) = 162 * q + 121 := join_affine_even (by omega)
  have left10 : collatzStep (162 * q + 121) = 486 * q + 364 := join_affine_odd (by omega) (by omega)
  have right1 : collatzStep (192 * q + 143) = 576 * q + 430 := join_affine_odd (by omega) (by omega)
  have right2 : collatzStep (576 * q + 430) = 288 * q + 215 := join_affine_even (by omega)
  have right3 : collatzStep (288 * q + 215) = 864 * q + 646 := join_affine_odd (by omega) (by omega)
  have right4 : collatzStep (864 * q + 646) = 432 * q + 323 := join_affine_even (by omega)
  have right5 : collatzStep (432 * q + 323) = 1296 * q + 970 := join_affine_odd (by omega) (by omega)
  have right6 : collatzStep (1296 * q + 970) = 648 * q + 485 := join_affine_even (by omega)
  have right7 : collatzStep (648 * q + 485) = 1944 * q + 1456 := join_affine_odd (by omega) (by omega)
  have right8 : collatzStep (1944 * q + 1456) = 972 * q + 728 := join_affine_even (by omega)
  have right9 : collatzStep (972 * q + 728) = 486 * q + 364 := join_affine_even (by omega)
  simp only [Function.iterate_succ_apply, Function.iterate_zero_apply,
    left1, left2, left3, left4, left5, left6, left7, left8, left9, left10,
    right1, right2, right3, right4, right5, right6, right7, right8, right9]

lemma no_mismatch_at_joined_residue {n : ℕ}
    (hres : n % 64 ∈ ([7, 24, 39, 47] : List ℕ))
    (hadj : (∃ t : ℕ, collatzStep^[t] n = 1) ↔ (∃ t : ℕ, collatzStep^[t] (n + 1) = 1)) :
    (∃ t : ℕ, collatzStep^[t] n = 1) ↔ (∃ t : ℕ, collatzStep^[t] (3 * n + 2) = 1) := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hres
  rcases hres with h7 | h24 | h39 | h47
  · exact reaches_one_iff_of_coalesce (join_mod32_7 n (by omega))
  · exact hadj.trans (reaches_one_iff_of_coalesce (join_mod64_24 n h24))
  · exact reaches_one_iff_of_coalesce (join_mod32_7 n (by omega))
  · exact reaches_one_iff_of_coalesce (join_mod64_47 n h47)

theorem main : H1 → H2 → OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2.H2 := by
  intro hEven hOdd
  obtain ⟨Ce, hCe⟩ := hEven
  obtain ⟨Co, hCo⟩ := hOdd
  refine ⟨Ce + Co, ?_⟩
  intro N
  let bad (n : ℕ) : Prop :=
    1 ≤ n ∧ n % 16 ∈ ([0, 3, 4, 5, 7, 8, 12, 13, 15] : List ℕ) ∧
    ((∃ t : ℕ, collatzStep^[t] n = 1) ↔ (∃ t : ℕ, collatzStep^[t] (n + 1) = 1)) ∧
    ¬ ((∃ t : ℕ, collatzStep^[t] n = 1) ↔ (∃ t : ℕ, collatzStep^[t] (3 * n + 2) = 1))
  let remaining (n : ℕ) : Prop := n % 64 ∉ ([7, 24, 39, 47] : List ℕ)
  let weight (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)
  let evenWeight (n : ℕ) : ℝ := if bad n ∧ remaining n ∧ n % 2 = 0 then weight n else 0
  let oddWeight (n : ℕ) : ℝ := if bad n ∧ remaining n ∧ n % 2 = 1 then weight n else 0
  have hsplit (n : ℕ) : (if bad n then weight n else 0) = evenWeight n + oddWeight n := by
    by_cases hbad : bad n
    · have hrem : remaining n := by
        intro h
        exact hbad.2.2.2 (no_mismatch_at_joined_residue h hbad.2.2.1)
      by_cases heven : n % 2 = 0
      · simp [evenWeight, oddWeight, hbad, hrem, heven]
      · have hodd : n % 2 = 1 := by omega
        simp [evenWeight, oddWeight, hbad, hrem, hodd]
    · simp [evenWeight, oddWeight, hbad]
  change (∑ n ∈ Finset.range N, if bad n then weight n else 0) ≤ Ce + Co
  calc
    _ = ∑ n ∈ Finset.range N, (evenWeight n + oddWeight n) :=
      Finset.sum_congr rfl fun n _ => hsplit n
    _ = (∑ n ∈ Finset.range N, evenWeight n) + (∑ n ∈ Finset.range N, oddWeight n) :=
      Finset.sum_add_distrib
    _ ≤ Ce + Co := add_le_add (hCe N) (hCo N)

end OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2_H2_R2
