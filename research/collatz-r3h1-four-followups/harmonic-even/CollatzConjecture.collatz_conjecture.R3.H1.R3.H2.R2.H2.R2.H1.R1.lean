import OMAReductions.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2_H2_R2

-- Credit: @ilakkmanoharan
-- Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA
-- ORCID 0009-0008-8073-5416. OpenAI Codex assisted with formalization.

/-!
Even indexed mismatches are confined to positions zero and four in each
block of eight. Ordinary Collatz orbit equivalences compress the first
position to a triple of basin labels and the second to a pair.
-/

namespace OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2_H2_R2_H1_R1

open CollatzConjecture Classical
open OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3 (basin_double_iff basin_odd_iff)
open scoped BigOperators

/-- At the fourth position of each block, only two basin labels are needed. -/
def H1 : Prop :=
  ∃ C : ℝ, ∀ N : ℕ,
    (∑ j ∈ Finset.range N,
      if ¬ ((∃ t : ℕ, collatzStep^[t] (3 * j + 2) = 1) ↔
            (∃ t : ℕ, collatzStep^[t] (27 * j + 17) = 1))
      then (1 : ℝ) / (((8 * j + 4 : ℕ) : ℝ) + 1) else 0) ≤ C

/-- The initial positions retain a triple and omit block indices congruent to three modulo eight. -/
def H2 : Prop :=
  ∃ C : ℝ, ∀ N : ℕ,
    (∑ j ∈ Finset.range N,
      if (1 ≤ j ∧
          ((∃ t : ℕ, collatzStep^[t] j = 1) ↔ (∃ t : ℕ, collatzStep^[t] (9 * j + 2) = 1)) ∧
          ¬ ((∃ t : ℕ, collatzStep^[t] j = 1) ↔ (∃ t : ℕ, collatzStep^[t] (9 * j + 1) = 1))) ∧
         j % 8 ≠ 3
      then (1 : ℝ) / (((8 * j : ℕ) : ℝ) + 1) else 0) ≤ C

lemma sum_by_blocks_of_eight (f : ℕ → ℝ) (N : ℕ) :
    (∑ n ∈ Finset.range (8 * N), f n) =
      ∑ j ∈ Finset.range N,
        (f (8 * j) + f (8 * j + 1) + f (8 * j + 2) + f (8 * j + 3) +
          f (8 * j + 4) + f (8 * j + 5) + f (8 * j + 6) + f (8 * j + 7)) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [Nat.mul_succ, Finset.sum_range_add, ih, Finset.sum_range_succ _ N]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, add_zero]

lemma zero_position_labels (b : ℕ → Prop)
    (double : ∀ m, b (2 * m) ↔ b m) (odd : ∀ m, b (2 * m + 1) ↔ b (3 * m + 2))
    (j : ℕ) :
    (b (8 * j) ↔ b j) ∧
    (b (8 * j + 1) ↔ b (9 * j + 2)) ∧
    (b (3 * (8 * j) + 2) ↔ b (9 * j + 1)) := by
  refine ⟨?_, ?_, ?_⟩
  · simpa only [show 2 * (2 * (2 * j)) = 8 * j by omega] using
      (double (2 * (2 * j))).trans ((double (2 * j)).trans (double j))
  · calc
      b (8 * j + 1) ↔ b (12 * j + 2) := by
        simpa only [show 2 * (4 * j) + 1 = 8 * j + 1 by omega,
          show 3 * (4 * j) + 2 = 12 * j + 2 by omega] using odd (4 * j)
      _ ↔ b (6 * j + 1) := by
        simpa only [show 2 * (6 * j + 1) = 12 * j + 2 by omega] using double (6 * j + 1)
      _ ↔ b (9 * j + 2) := by
        simpa only [show 2 * (3 * j) + 1 = 6 * j + 1 by omega,
          show 3 * (3 * j) + 2 = 9 * j + 2 by omega] using odd (3 * j)
  · calc
      b (3 * (8 * j) + 2) ↔ b (12 * j + 1) := by
        simpa only [show 2 * (12 * j + 1) = 3 * (8 * j) + 2 by omega] using double (12 * j + 1)
      _ ↔ b (18 * j + 2) := by
        simpa only [show 2 * (6 * j) + 1 = 12 * j + 1 by omega,
          show 3 * (6 * j) + 2 = 18 * j + 2 by omega] using odd (6 * j)
      _ ↔ b (9 * j + 1) := by
        simpa only [show 2 * (9 * j + 1) = 18 * j + 2 by omega] using double (9 * j + 1)

lemma fourth_position_labels (b : ℕ → Prop)
    (double : ∀ m, b (2 * m) ↔ b m) (odd : ∀ m, b (2 * m + 1) ↔ b (3 * m + 2))
    (j : ℕ) :
    (b (8 * j + 4) ↔ b (3 * j + 2)) ∧
    (b (8 * j + 4 + 1) ↔ b (3 * j + 2)) ∧
    (b (3 * (8 * j + 4) + 2) ↔ b (27 * j + 17)) := by
  refine ⟨?_, ?_, ?_⟩
  · calc
      b (8 * j + 4) ↔ b (2 * j + 1) := by
        simpa only [show 2 * (2 * (2 * j + 1)) = 8 * j + 4 by omega] using
          (double (2 * (2 * j + 1))).trans (double (2 * j + 1))
      _ ↔ b (3 * j + 2) := odd j
  · calc
      b (8 * j + 4 + 1) ↔ b (12 * j + 8) := by
        simpa only [show 2 * (4 * j + 2) + 1 = 8 * j + 4 + 1 by omega,
          show 3 * (4 * j + 2) + 2 = 12 * j + 8 by omega] using odd (4 * j + 2)
      _ ↔ b (3 * j + 2) := by
        simpa only [show 2 * (2 * (3 * j + 2)) = 12 * j + 8 by omega] using
          (double (2 * (3 * j + 2))).trans (double (3 * j + 2))
  · calc
      b (3 * (8 * j + 4) + 2) ↔ b (12 * j + 7) := by
        simpa only [show 2 * (12 * j + 7) = 3 * (8 * j + 4) + 2 by omega] using double (12 * j + 7)
      _ ↔ b (18 * j + 11) := by
        simpa only [show 2 * (6 * j + 3) + 1 = 12 * j + 7 by omega,
          show 3 * (6 * j + 3) + 2 = 18 * j + 11 by omega] using odd (6 * j + 3)
      _ ↔ b (27 * j + 17) := by
        simpa only [show 2 * (9 * j + 5) + 1 = 18 * j + 11 by omega,
          show 3 * (9 * j + 5) + 2 = 27 * j + 17 by omega] using odd (9 * j + 5)

theorem main : H1 → H2 →
    OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2_H2_R2.H1 := by
  rintro ⟨Cfour, hFour⟩ ⟨Czero, hZero⟩
  let b (n : ℕ) : Prop := ∃ t : ℕ, collatzStep^[t] n = 1
  let f (n : ℕ) : ℝ :=
    if (1 ≤ n ∧ n % 16 ∈ ([0, 3, 4, 5, 7, 8, 12, 13, 15] : List ℕ) ∧
        (b n ↔ b (n + 1)) ∧ ¬ (b n ↔ b (3 * n + 2))) ∧
       n % 64 ∉ ([7, 24, 39, 47] : List ℕ) ∧ n % 2 = 0
    then 1 / ((n : ℝ) + 1) else 0
  let fourth (j : ℕ) : ℝ :=
    if ¬ (b (3 * j + 2) ↔ b (27 * j + 17)) then 1 / (((8 * j + 4 : ℕ) : ℝ) + 1) else 0
  let initial (j : ℕ) : ℝ :=
    if (1 ≤ j ∧ (b j ↔ b (9 * j + 2)) ∧ ¬ (b j ↔ b (9 * j + 1))) ∧ j % 8 ≠ 3
    then 1 / (((8 * j : ℕ) : ℝ) + 1) else 0
  have hfirst (j : ℕ) : f (8 * j) = initial j := by
    obtain ⟨hb, hn, ht⟩ := zero_position_labels b basin_double_iff basin_odd_iff j
    have hallowed : (8 * j) % 16 ∈ ([0, 3, 4, 5, 7, 8, 12, 13, 15] : List ℕ) := by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      omega
    have hrem : ((8 * j) % 64 ∉ ([7, 24, 39, 47] : List ℕ)) ↔ j % 8 ≠ 3 := by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      omega
    have hpos : 1 ≤ 8 * j ↔ 1 ≤ j := by omega
    have hpar : (8 * j) % 2 = 0 := by omega
    simp only [f, initial, hb, hn, ht, hallowed, hrem, hpos, hpar, true_and, and_true]
  have hfourth (j : ℕ) : f (8 * j + 4) = fourth j := by
    obtain ⟨hb, hn, ht⟩ := fourth_position_labels b basin_double_iff basin_odd_iff j
    have hallowed : (8 * j + 4) % 16 ∈ ([0, 3, 4, 5, 7, 8, 12, 13, 15] : List ℕ) := by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      omega
    have hrem : (8 * j + 4) % 64 ∉ ([7, 24, 39, 47] : List ℕ) := by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      omega
    have hpos : 1 ≤ 8 * j + 4 := by omega
    have hpar : (8 * j + 4) % 2 = 0 := by omega
    simp only [f, fourth, hb, hn, ht, hallowed, hrem, hpos, hpar, iff_self, not_false_eq_true,
      true_and, and_true]
  have hpositions (j i : ℕ) (hi : i < 8)
      (hr : (8 * j + i) % 16 ∈ ([0, 3, 4, 5, 7, 8, 12, 13, 15] : List ℕ))
      (hp : (8 * j + i) % 2 = 0) : i = 0 ∨ i = 4 := by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    omega
  have hnone (j i : ℕ) (hi : i < 8) (h₀ : i ≠ 0) (h₄ : i ≠ 4) : f (8 * j + i) = 0 := by
    apply if_neg
    intro h
    exact (hpositions j i hi h.1.2.1 h.2.2).elim h₀ h₄
  have hcompress (N : ℕ) :
      (∑ n ∈ Finset.range (8 * N), f n) =
        ∑ j ∈ Finset.range N, (initial j + fourth j) := by
    rw [sum_by_blocks_of_eight]
    refine Finset.sum_congr rfl fun j _ => ?_
    simp only [hfirst j, hfourth j,
      hnone j 1 (by decide) (by decide) (by decide),
      hnone j 2 (by decide) (by decide) (by decide),
      hnone j 3 (by decide) (by decide) (by decide),
      hnone j 5 (by decide) (by decide) (by decide),
      hnone j 6 (by decide) (by decide) (by decide),
      hnone j 7 (by decide) (by decide) (by decide), add_zero]
  refine ⟨Czero + Cfour, fun N => ?_⟩
  change (∑ n ∈ Finset.range N, f n) ≤ Czero + Cfour
  calc
    _ ≤ ∑ n ∈ Finset.range (8 * N), f n := by
      refine Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono (by omega)) ?_
      intro n _ _
      dsimp [f]
      split <;> positivity
    _ = ∑ j ∈ Finset.range N, (initial j + fourth j) := hcompress N
    _ = (∑ j ∈ Finset.range N, initial j) + ∑ j ∈ Finset.range N, fourth j := Finset.sum_add_distrib
    _ ≤ Czero + Cfour := add_le_add (hZero N) (hFour N)

end OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2_H2_R2_H1_R1
