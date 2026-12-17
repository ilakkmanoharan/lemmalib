import OMAReductions.R_CollatzConjecture_collatz_conjecture_R3_H1_R4

-- Credit: @ilakkmanoharan
-- Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA
-- ORCID 0009-0008-8073-5416. Formalization assisted by OpenAI Codex.
-- H1 uses the target-one case of Lech Mazur's predecessor-density theorem,
-- also cited in the merged root reduction R3. H2 is a finite pair estimate.

namespace OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R4_H2_R3

open CollatzConjecture Classical

private lemma one_period_multiple (k : ℕ) : collatzStep^[3 * k] 1 = 1 := by
  have period : collatzStep^[3] 1 = 1 := by decide
  induction k with
  | zero => rfl
  | succ k ih =>
      rw [Nat.mul_succ, Function.iterate_add_apply, period, ih]

private lemma reaches_one_of_meets {a b i j : ℕ}
    (ha : ∃ k : ℕ, collatzStep^[k] a = 1)
    (hmeet : collatzStep^[i] a = collatzStep^[j] b) :
    ∃ k : ℕ, collatzStep^[k] b = 1 := by
  obtain ⟨k, hk⟩ := ha
  let u := 3 * i + k
  have hi : i ≤ u := by dsimp [u]; omega
  have hu : collatzStep^[u] a = 1 := by
    rw [show u = 3 * i + k from rfl, Function.iterate_add_apply, hk, one_period_multiple]
  refine ⟨u - i + j, ?_⟩
  rw [Function.iterate_add_apply, ← hmeet, ← Function.iterate_add_apply,
    Nat.sub_add_cancel hi, hu]

/-- The basin of one has positive lower natural density. -/
def H1 : Prop :=
  ∃ c N : ℕ, 0 < c ∧ ∀ X : ℕ, N ≤ X →
    X ≤ c * ((Finset.range X).filter
      (fun a => ∃ k : ℕ, collatzStep^[k] a = 1)).card

/-- At arbitrarily large cutoffs the reciprocal-weighted number of
asynchronous nonmeeting pairs is arbitrarily small relative to the total mass.
Both orbits in a pair are observed at times between zero and the common deadline. -/
def H2 : Prop :=
  ∀ D M : ℕ, 0 < D → ∃ X T : ℕ, M ≤ X ∧
    (D : ℚ) * (∑ a ∈ Finset.range X,
      ∑ b ∈ (Finset.range X).filter (fun b => 1 ≤ b ∧
        ¬ ∃ i ≤ T, ∃ j ≤ T, collatzStep^[i] a = collatzStep^[j] b),
        (1 : ℚ) / b) <
    (X : ℚ) * ∑ b ∈ Finset.range X, (1 : ℚ) / (b + 1)

theorem main : H1 → H2 → OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R4.H2 := by
  intro hdensity hpairs d M hd
  obtain ⟨c, N, hc, hcount⟩ := hdensity
  obtain ⟨X, T, hX, hpair⟩ := hpairs (d * c) (max M (max N 1)) (Nat.mul_pos hd hc)
  have hXM : M ≤ X := (le_max_left _ _).trans hX
  have hXN : N ≤ X := (le_max_left _ _).trans ((le_max_right _ _).trans hX)
  have hXpos : 0 < X := (le_max_right _ _).trans ((le_max_right _ _).trans hX)
  let A := (Finset.range X).filter (fun a => ∃ k : ℕ, collatzStep^[k] a = 1)
  let B := (Finset.range X).filter (fun b => 1 ≤ b ∧ ¬ ∃ k : ℕ, collatzStep^[k] b = 1)
  let Bpair := fun a => (Finset.range X).filter (fun b => 1 ≤ b ∧
    ¬ ∃ i ≤ T, ∃ j ≤ T, collatzStep^[i] a = collatzStep^[j] b)
  let w := fun b : ℕ => (1 : ℚ) / b
  let missing := ∑ b ∈ B, w b
  let pairs := ∑ a ∈ Finset.range X, ∑ b ∈ Bpair a, w b
  let total := ∑ b ∈ Finset.range X, (1 : ℚ) / (b + 1)
  have hw (b : ℕ) : 0 ≤ w b := by dsimp [w]; positivity
  have hmiss : 0 ≤ missing := Finset.sum_nonneg (fun b _ => hw b)
  have hrow (a : ℕ) (ha : a ∈ A) : missing ≤ ∑ b ∈ Bpair a, w b := by
    have hsubset : B ⊆ Bpair a := by
      intro b hb
      obtain ⟨hbrange, hbpos, hbnothit⟩ := Finset.mem_filter.mp hb
      have hahit := (Finset.mem_filter.mp ha).2
      exact Finset.mem_filter.mpr ⟨hbrange, hbpos, fun ⟨i, _, j, _, he⟩ =>
        hbnothit (reaches_one_of_meets hahit he)⟩
    exact Finset.sum_le_sum_of_subset_of_nonneg hsubset (fun b _ _ => hw b)
  have hmass : (A.card : ℚ) * missing ≤ pairs := by
    calc
      (A.card : ℚ) * missing = ∑ _a ∈ A, missing := by simp [nsmul_eq_mul]
      _ ≤ ∑ a ∈ A, ∑ b ∈ Bpair a, w b := Finset.sum_le_sum (fun a ha => hrow a ha)
      _ ≤ pairs := Finset.sum_le_sum_of_subset_of_nonneg
        (Finset.filter_subset _ _) (fun a _ _ => Finset.sum_nonneg (fun b _ => hw b))
  have hcountR : (X : ℚ) ≤ (c : ℚ) * A.card := by
    exact_mod_cast hcount X hXN
  have hdc : 0 ≤ (d : ℚ) * c := by positivity
  have hweighted : (X : ℚ) * ((d : ℚ) * missing) ≤ ((d : ℚ) * c) * pairs := by
    calc
      (X : ℚ) * ((d : ℚ) * missing) ≤
          ((c : ℚ) * A.card) * ((d : ℚ) * missing) :=
        mul_le_mul_of_nonneg_right hcountR (mul_nonneg (by positivity) hmiss)
      _ = ((d : ℚ) * c) * ((A.card : ℚ) * missing) := by ring
      _ ≤ ((d : ℚ) * c) * pairs := mul_le_mul_of_nonneg_left hmass hdc
  have hpairR : ((d : ℚ) * c) * pairs < (X : ℚ) * total := by
    simpa only [Nat.cast_mul] using hpair
  have hstrict := hweighted.trans_lt hpairR
  have hXposR : 0 < (X : ℚ) := by exact_mod_cast hXpos
  exact ⟨X, hXM, lt_of_mul_lt_mul_left hstrict hXposR.le⟩

end OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R4_H2_R3
