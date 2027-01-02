import OMAReductions.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2_H2_R2

-- Credit: @ilakkmanoharan
-- Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA
-- ORCID 0009-0008-8073-5416. OpenAI Codex assisted with formalization.

namespace OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2_H2_R2_H2_R1

open CollatzConjecture Classical
open OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2 (reaches_one_iff_of_coalesce)
open OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2_H2_R2
  (join_affine_even join_affine_odd join_mod64_47)
open scoped BigOperators

/-- Harmonic control of the three reduced orbit labels in the `8*j+5` lane. -/
def H1 : Prop :=
  ∃ C : ℝ, ∀ N : ℕ,
    (∑ j ∈ Finset.range N,
      if ((∃ t : ℕ, collatzStep^[t] (3 * j + 2) = 1) ↔
          (∃ t : ℕ, collatzStep^[t] (4 * j + 3) = 1)) ∧
        ¬ ((∃ t : ℕ, collatzStep^[t] (3 * j + 2) = 1) ↔
           (∃ t : ℕ, collatzStep^[t] (18 * j + 13) = 1))
      then (1 : ℝ) / ((j : ℝ) + 1) else 0) ≤ C

/-- Harmonic control of the `4*j+3` lane after two further residue exclusions. -/
def H2 : Prop :=
  ∃ C : ℝ, ∀ N : ℕ,
    (∑ j ∈ Finset.range N,
      if (j % 16 ∈ ([0, 3, 4, 5, 7, 8, 12, 13, 15] : List ℕ) ∧
        j % 32 ≠ 7 ∧ j % 64 ≠ 47) ∧
        ((∃ t : ℕ, collatzStep^[t] (6 * j + 5) = 1) ↔
          (∃ t : ℕ, collatzStep^[t] (j + 1) = 1)) ∧
        ¬ ((∃ t : ℕ, collatzStep^[t] (6 * j + 5) = 1) ↔
           (∃ t : ℕ, collatzStep^[t] (18 * j + 17) = 1))
      then (1 : ℝ) / ((j : ℝ) + 1) else 0) ≤ C

lemma hit_iff_at_endpoint {a b s : ℕ} (h : collatzStep^[s] a = b) :
    (∃ t : ℕ, collatzStep^[t] a = 1) ↔ (∃ t : ℕ, collatzStep^[t] b = 1) :=
  reaches_one_iff_of_coalesce (show collatzStep^[s] a = collatzStep^[0] b from h)

private lemma lane_a_endpoints (j : ℕ) :
    collatzStep^[4] (8 * j + 5) = 3 * j + 2 ∧
    collatzStep (8 * j + 5 + 1) = 4 * j + 3 ∧
    collatzStep^[3] (3 * (8 * j + 5) + 2) = 18 * j + 13 := by
  have a1 : collatzStep (8 * j + 5) = 24 * j + 16 := join_affine_odd (by omega) (by omega)
  have a2 : collatzStep (24 * j + 16) = 12 * j + 8 := join_affine_even (by omega)
  have a3 : collatzStep (12 * j + 8) = 6 * j + 4 := join_affine_even (by omega)
  have a4 : collatzStep (6 * j + 4) = 3 * j + 2 := join_affine_even (by omega)
  have c1 : collatzStep (3 * (8 * j + 5) + 2) = 72 * j + 52 := join_affine_odd (by omega) (by omega)
  have c2 : collatzStep (72 * j + 52) = 36 * j + 26 := join_affine_even (by omega)
  have c3 : collatzStep (36 * j + 26) = 18 * j + 13 := join_affine_even (by omega)
  exact ⟨by simp only [Function.iterate_succ_apply, Function.iterate_zero_apply, a1, a2, a3, a4],
    join_affine_even (by omega),
    by simp only [Function.iterate_succ_apply, Function.iterate_zero_apply, c1, c2, c3]⟩

private lemma lane_b_endpoints (j : ℕ) :
    collatzStep^[2] (4 * j + 3) = 6 * j + 5 ∧
    collatzStep^[2] (4 * j + 3 + 1) = j + 1 ∧
    collatzStep^[2] (3 * (4 * j + 3) + 2) = 18 * j + 17 := by
  have a1 : collatzStep (4 * j + 3) = 12 * j + 10 := join_affine_odd (by omega) (by omega)
  have a2 : collatzStep (12 * j + 10) = 6 * j + 5 := join_affine_even (by omega)
  have b1 : collatzStep (4 * j + 3 + 1) = 2 * j + 2 := join_affine_even (by omega)
  have b2 : collatzStep (2 * j + 2) = j + 1 := join_affine_even (by omega)
  have c1 : collatzStep (3 * (4 * j + 3) + 2) = 36 * j + 34 := join_affine_odd (by omega) (by omega)
  have c2 : collatzStep (36 * j + 34) = 18 * j + 17 := join_affine_even (by omega)
  exact ⟨by simp only [Function.iterate_succ_apply, Function.iterate_zero_apply, a1, a2],
    by simp only [Function.iterate_succ_apply, Function.iterate_zero_apply, b1, b2],
    by simp only [Function.iterate_succ_apply, Function.iterate_zero_apply, c1, c2]⟩

private lemma paired_lift (j : ℕ)
    (h : (∃ t : ℕ, collatzStep^[t] (6 * j + 5) = 1) ↔
      (∃ t : ℕ, collatzStep^[t] (3 * (6 * j + 5) + 2) = 1)) :
    (∃ t : ℕ, collatzStep^[t] (4 * j + 3) = 1) ↔
      (∃ t : ℕ, collatzStep^[t] (3 * (4 * j + 3) + 2) = 1) := by
  obtain ⟨ha, _, hc⟩ := lane_b_endpoints j
  rw [show 3 * (6 * j + 5) + 2 = 18 * j + 17 by omega] at h
  exact (hit_iff_at_endpoint ha).trans (h.trans (hit_iff_at_endpoint hc).symm)

private lemma agree_mod32_7 (j : ℕ) (h : j % 32 = 7) :
    (∃ t : ℕ, collatzStep^[t] (4 * j + 3) = 1) ↔
      (∃ t : ℕ, collatzStep^[t] (3 * (4 * j + 3) + 2) = 1) := by
  apply paired_lift
  exact reaches_one_iff_of_coalesce (join_mod64_47 (6 * j + 5) (by omega))

private lemma agree_mod64_47 (j : ℕ) (h : j % 64 = 47) :
    (∃ t : ℕ, collatzStep^[t] (4 * j + 3) = 1) ↔
      (∃ t : ℕ, collatzStep^[t] (3 * (4 * j + 3) + 2) = 1) := by
  apply paired_lift
  let k := (6 * j + 5) / 4
  have hk : 6 * j + 5 = 4 * k + 3 := by dsimp [k]; omega
  have hk7 : k % 32 = 7 := by dsimp [k]; omega
  simpa only [← hk] using agree_mod32_7 k hk7

private lemma lane_sum_le (f : ℕ → ℝ) (hf : ∀ j, 0 ≤ f j) (p r N : ℕ) :
    (∑ n ∈ Finset.range N, if n % p = r then f (n / p) else 0) ≤
      ∑ j ∈ Finset.range N, f j := by
  rw [← Finset.sum_filter]
  let S := (Finset.range N).filter (fun n => n % p = r)
  have hinj : Set.InjOn (fun n : ℕ => n / p) (S : Set ℕ) := by
    intro a ha b hb hab
    have hma := (Finset.mem_filter.mp (show a ∈ S from ha)).2
    have hmb := (Finset.mem_filter.mp (show b ∈ S from hb)).2
    change a / p = b / p at hab
    calc
      a = a % p + p * (a / p) := (Nat.mod_add_div a p).symm
      _ = b % p + p * (b / p) := by rw [hma, hmb, hab]
      _ = b := Nat.mod_add_div b p
  have hsub : S.image (fun n => n / p) ⊆ Finset.range N := by
    intro j hj
    obtain ⟨n, hn, rfl⟩ := Finset.mem_image.mp hj
    have hn' : n ∈ (Finset.range N).filter (fun n => n % p = r) := hn
    exact Finset.mem_range.mpr ((Nat.div_le_self _ _).trans_lt
      (Finset.mem_range.mp (Finset.mem_filter.mp hn').1))
  change (∑ n ∈ S, f (n / p)) ≤ ∑ j ∈ Finset.range N, f j
  calc
    _ = ∑ j ∈ S.image (fun n => n / p), f j := (Finset.sum_image hinj).symm
    _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg hsub (fun j _ _ => hf j)

private lemma harmonic_index_le (n p : ℕ) :
    (1 : ℝ) / ((n : ℝ) + 1) ≤ 1 / (((n / p : ℕ) : ℝ) + 1) := by
  apply one_div_le_one_div_of_le (by positivity)
  have h : (((n / p : ℕ) : ℝ)) ≤ (n : ℝ) := by exact_mod_cast Nat.div_le_self n p
  linarith only [h]

theorem main : H1 → H2 → OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2_H2_R2.H2 := by
  intro hA hB
  obtain ⟨CA, hCA⟩ := hA
  obtain ⟨CB, hCB⟩ := hB
  refine ⟨CA + CB, ?_⟩
  intro N
  let P (n : ℕ) : Prop := ∃ t : ℕ, collatzStep^[t] n = 1
  let w (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)
  let gate (n : ℕ) : Prop := n % 16 ∈ ([0, 3, 4, 5, 7, 8, 12, 13, 15] : List ℕ)
  let remaining (n : ℕ) : Prop := n % 64 ∉ ([7, 24, 39, 47] : List ℕ)
  let bad (n : ℕ) : Prop :=
    (1 ≤ n ∧ gate n ∧ (P n ↔ P (n + 1)) ∧ ¬ (P n ↔ P (3 * n + 2))) ∧
      remaining n ∧ n % 2 = 1
  let FA (j : ℕ) : ℝ :=
    if (P (3 * j + 2) ↔ P (4 * j + 3)) ∧ ¬ (P (3 * j + 2) ↔ P (18 * j + 13))
    then w j else 0
  let FB (j : ℕ) : ℝ :=
    if (gate j ∧ j % 32 ≠ 7 ∧ j % 64 ≠ 47) ∧
      (P (6 * j + 5) ↔ P (j + 1)) ∧ ¬ (P (6 * j + 5) ↔ P (18 * j + 17))
    then w j else 0
  have hw (j : ℕ) : 0 ≤ w j := by dsimp [w]; positivity
  have hFA (j : ℕ) : 0 ≤ FA j := by
    unfold FA
    split
    · exact hw j
    · exact le_rfl
  have hFB (j : ℕ) : 0 ≤ FB j := by
    unfold FB
    split
    · exact hw j
    · exact le_rfl
  have hpoint (n : ℕ) : (if bad n then w n else 0) ≤
      (if n % 8 = 5 then FA (n / 8) else 0) + (if n % 4 = 3 then FB (n / 4) else 0) := by
    by_cases hn : bad n
    · have hparts := hn
      rcases hparts with ⟨⟨_, hg, hadj, hsep⟩, hrem, hOdd⟩
      by_cases hl : n % 4 = 3
      · have hn8 : n % 8 ≠ 5 := by omega
        let j := n / 4
        have hnj : n = 4 * j + 3 := by dsimp [j]; omega
        have hgJ : gate j := by
          simp only [gate, List.mem_cons, List.not_mem_nil, or_false] at hg ⊢
          simp only [remaining, List.mem_cons, List.not_mem_nil, or_false] at hrem
          omega
        have h32 : j % 32 ≠ 7 := by
          intro hj
          exact hsep (by simpa only [← hnj] using agree_mod32_7 j hj)
        have h64 : j % 64 ≠ 47 := by
          intro hj
          exact hsep (by simpa only [← hnj] using agree_mod64_47 j hj)
        obtain ⟨a, b, c⟩ := lane_b_endpoints j
        rw [hnj] at hadj hsep
        have hleft := hit_iff_at_endpoint a
        have hmiddle := hit_iff_at_endpoint b
        have hright := hit_iff_at_endpoint c
        have hAgree : P (6 * j + 5) ↔ P (j + 1) := hleft.symm.trans (hadj.trans hmiddle)
        have hDiff : ¬ (P (6 * j + 5) ↔ P (18 * j + 17)) :=
          fun h => hsep (hleft.trans (h.trans hright.symm))
        have hFBj : FB j = w j := by
          unfold FB
          exact if_pos ⟨⟨hgJ, h32, h64⟩, hAgree, hDiff⟩
        simp only [if_pos hn, if_neg hn8, if_pos hl, zero_add]
        change w n ≤ FB j
        rw [hFBj]
        exact harmonic_index_le n 4
      · have hn8 : n % 8 = 5 := by
          simp only [gate, List.mem_cons, List.not_mem_nil, or_false] at hg
          omega
        let j := n / 8
        have hnj : n = 8 * j + 5 := by dsimp [j]; omega
        obtain ⟨a, b, c⟩ := lane_a_endpoints j
        rw [hnj] at hadj hsep
        have hleft := hit_iff_at_endpoint a
        have b' : collatzStep^[1] (8 * j + 5 + 1) = 4 * j + 3 := by
          simpa only [Function.iterate_succ_apply, Function.iterate_zero_apply] using b
        have hmiddle := hit_iff_at_endpoint b'
        have hright := hit_iff_at_endpoint c
        have hAgree : P (3 * j + 2) ↔ P (4 * j + 3) := hleft.symm.trans (hadj.trans hmiddle)
        have hDiff : ¬ (P (3 * j + 2) ↔ P (18 * j + 13)) :=
          fun h => hsep (hleft.trans (h.trans hright.symm))
        have hFAj : FA j = w j := by
          unfold FA
          exact if_pos ⟨hAgree, hDiff⟩
        simp only [if_pos hn, if_pos hn8, if_neg hl, add_zero]
        change w n ≤ FA j
        rw [hFAj]
        exact harmonic_index_le n 8
    · rw [if_neg hn]
      exact add_nonneg (by split; exact hFA _; exact le_rfl) (by split; exact hFB _; exact le_rfl)
  change (∑ n ∈ Finset.range N, if bad n then w n else 0) ≤ CA + CB
  calc
    _ ≤ ∑ n ∈ Finset.range N, ((if n % 8 = 5 then FA (n / 8) else 0) +
          (if n % 4 = 3 then FB (n / 4) else 0)) := Finset.sum_le_sum (fun n _ => hpoint n)
    _ = (∑ n ∈ Finset.range N, if n % 8 = 5 then FA (n / 8) else 0) +
          (∑ n ∈ Finset.range N, if n % 4 = 3 then FB (n / 4) else 0) := Finset.sum_add_distrib
    _ ≤ (∑ j ∈ Finset.range N, FA j) + (∑ j ∈ Finset.range N, FB j) :=
      add_le_add (lane_sum_le FA hFA 8 5 N) (lane_sum_le FB hFB 4 3 N)
    _ ≤ CA + CB := add_le_add (hCA N) (hCB N)

end OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2_H2_R2_H2_R1
