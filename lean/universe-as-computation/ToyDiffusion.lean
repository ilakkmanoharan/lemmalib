import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# UAC-079: Exact certificates for an 80-site diffusion-decay model

By Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA.
ORCID: 0009-0008-8073-5416. AI assisted with formalization.

For decay `p / q`, compute `a₀ = 0`, `a₁ = 1`, and
`aₙ₊₂ = (2q + p) aₙ₊₁ - q² aₙ` over the integers. The profile is
`uᵢ = qⁱ a₇₉₋ᵢ / a₇₉`. This scaling keeps the recurrence integral and
allows the thresholds and observation intervals to be checked without rounding.
-/

namespace UAC.ToyDiffusion

set_option maxRecDepth 4096
set_option maxHeartbeats 2000000

/-- The successive terms `aₙ` and `aₙ₊₁` in the scaled reverse recurrence. -/
def scaledTail (p q : ℤ) : ℕ → ℤ × ℤ
  | 0 => (0, 1)
  | n + 1 =>
    let (a, b) := scaledTail p q n
    (b, (2 * q + p) * b - q ^ 2 * a)

def scaledTerm (p q : ℤ) (n : ℕ) : ℤ := (scaledTail p q n).1

theorem scaledTerm_recurrence (p q : ℤ) (n : ℕ) :
    scaledTerm p q (n + 2) =
      (2 * q + p) * scaledTerm p q (n + 1) - q ^ 2 * scaledTerm p q n := by
  unfold scaledTerm
  cases h : scaledTail p q n with
  | mk a b => simp [scaledTail, h]

def profileNumerator (p q : ℤ) (i : ℕ) : ℤ := q ^ i * scaledTerm p q (79 - i)

/-- The concentration `uᵢ` at site `i`, for `0 ≤ i ≤ 79`. -/
def profile (p q : ℤ) (i : ℕ) : ℚ :=
  (profileNumerator p q i : ℚ) / (scaledTerm p q 79 : ℚ)

theorem profileNumerator_recurrence (p q : ℤ) (i : ℕ) (hi : i < 78) :
    q * profileNumerator p q i + q * profileNumerator p q (i + 2) =
      (2 * q + p) * profileNumerator p q (i + 1) := by
  have h₀ : 79 - i = (79 - (i + 2)) + 2 := by omega
  have h₁ : 79 - (i + 1) = (79 - (i + 2)) + 1 := by omega
  unfold profileNumerator
  rw [h₀, h₁, scaledTerm_recurrence, pow_succ q (i + 1), pow_succ q i]
  ring

/-- Boundary conditions and the 78 interior equations at unit diffusion and spacing. -/
def IsSolution (p q : ℤ) (u : ℕ → ℚ) : Prop :=
  u 0 = 1 ∧ u 79 = 0 ∧
    ∀ i : ℕ, i < 78 → u i + u (i + 2) = (2 + (p : ℚ) / (q : ℚ)) * u (i + 1)

theorem profile_solves (p q : ℤ) (hq : q ≠ 0) (ha : scaledTerm p q 79 ≠ 0) :
    IsSolution p q (profile p q) := by
  have hqRat : (q : ℚ) ≠ 0 := by exact_mod_cast hq
  have haRat : (scaledTerm p q 79 : ℚ) ≠ 0 := by exact_mod_cast ha
  refine ⟨?_, ?_, ?_⟩
  · simp [profile, profileNumerator, haRat]
  · simp [profile, profileNumerator, scaledTerm, scaledTail]
  · intro i hi
    have hrec :
        (q : ℚ) * (profileNumerator p q i : ℚ) +
            (q : ℚ) * (profileNumerator p q (i + 2) : ℚ) =
          (2 * (q : ℚ) + (p : ℚ)) * (profileNumerator p q (i + 1) : ℚ) := by
      exact_mod_cast profileNumerator_recurrence p q i hi
    have hscaled :
        (q : ℚ) * profile p q i + (q : ℚ) * profile p q (i + 2) =
          (2 * (q : ℚ) + (p : ℚ)) * profile p q (i + 1) := by
      unfold profile
      calc
        _ = ((q : ℚ) * (profileNumerator p q i : ℚ) +
            (q : ℚ) * (profileNumerator p q (i + 2) : ℚ)) / (scaledTerm p q 79 : ℚ) := by
              ring
        _ = _ := by rw [hrec]; ring
    calc
      _ = ((q : ℚ) * profile p q i + (q : ℚ) * profile p q (i + 2)) / (q : ℚ) := by
        field_simp [hqRat]
      _ = _ := by rw [hscaled]; field_simp [hqRat]

private theorem no_positive_first_difference (c : ℚ) (hc : 0 ≤ c) (w : ℕ → ℚ)
    (hzero : w 0 = 0) (hlast : w 79 = 0)
    (hrec : ∀ i : ℕ, i < 78 → w i + w (i + 2) = (2 + c) * w (i + 1)) :
    ¬ 0 < w 1 := by
  intro hfirst
  have hgrowth : ∀ i : ℕ, i < 79 → 0 ≤ w i ∧ w i < w (i + 1) := by
    intro i
    induction i with
    | zero =>
      intro _
      simp [hzero, hfirst]
    | succ i ih =>
      intro hi
      obtain ⟨hnonneg, hstrict⟩ := ih (by omega)
      have hnext := hnonneg.trans hstrict.le
      have hmul := mul_nonneg hc hnext
      have hstep := hrec i (by omega)
      exact ⟨hnext, by change w (i + 1) < w (i + 2); linarith⟩
  obtain ⟨hnonneg, hstrict⟩ := hgrowth 78 (by decide)
  have hcontr : (0 : ℚ) < w 79 := lt_of_le_of_lt hnonneg hstrict
  rw [hlast] at hcontr
  exact (lt_irrefl 0) hcontr

/-- A nonnegative decay rate gives a unique profile on the 80 modeled sites. -/
theorem solution_unique (p q : ℤ) (hk : 0 ≤ (p : ℚ) / (q : ℚ))
    {u v : ℕ → ℚ} (hu : IsSolution p q u) (hv : IsSolution p q v) :
    ∀ i : ℕ, i < 80 → u i = v i := by
  let c : ℚ := (p : ℚ) / (q : ℚ)
  let w : ℕ → ℚ := fun i => u i - v i
  have hzero : w 0 = 0 := by simp [w, hu.1, hv.1]
  have hlast : w 79 = 0 := by simp [w, hu.2.1, hv.2.1]
  have hrec (i : ℕ) (hi : i < 78) : w i + w (i + 2) = (2 + c) * w (i + 1) := by
    dsimp [w, c]
    linarith [hu.2.2 i hi, hv.2.2 i hi]
  have hnotPos := no_positive_first_difference c hk w hzero hlast hrec
  have hnotNeg := no_positive_first_difference c hk (fun i => -w i)
    (by simp [hzero]) (by simp [hlast]) (by
      intro i hi
      linarith [hrec i hi])
  have hfirst : w 1 = 0 := by
    have hle := le_of_not_gt hnotPos
    have hge := le_of_not_gt hnotNeg
    linarith
  have hvanish : ∀ i : ℕ, i < 79 → w i = 0 ∧ w (i + 1) = 0 := by
    intro i
    induction i with
    | zero => exact fun _ => ⟨hzero, hfirst⟩
    | succ i ih =>
      intro hi
      obtain ⟨hleft, hright⟩ := ih (by omega)
      have hstep := hrec i (by omega)
      rw [hleft, hright] at hstep
      exact ⟨hright, by change w (i + 2) = 0; simpa using hstep⟩
  intro i hi
  have hz : w i = 0 := by
    by_cases h : i < 79
    · exact (hvanish i h).1
    · have heq : i = 79 := by omega
      simpa only [heq] using hlast
  exact sub_eq_zero.mp hz

/-- Labels A, B, and C are represented by `0`, `1`, and `2`. -/
def classification (u : ℚ) : ℕ :=
  if 13 / 20 ≤ u then 0 else if 1 / 4 ≤ u then 1 else 2

def classifyNumerator (a d : ℤ) : ℕ :=
  if 13 * d ≤ 20 * a then 0 else if d ≤ 4 * a then 1 else 2

theorem classifyNumerator_eq (p q : ℤ) (i : ℕ) (hd : 0 < scaledTerm p q 79) :
    classifyNumerator (profileNumerator p q i) (scaledTerm p q 79) =
      classification (profile p q i) := by
  let a := profileNumerator p q i
  let d := scaledTerm p q 79
  have hd' : 0 < (d : ℚ) := by exact_mod_cast hd
  have hA : 13 * d ≤ 20 * a ↔ (13 / 20 : ℚ) ≤ (a : ℚ) / (d : ℚ) := by
    rw [le_div_iff₀ hd']
    have hcast : 13 * d ≤ 20 * a ↔ (13 : ℚ) * (d : ℚ) ≤ 20 * (a : ℚ) := by
      exact_mod_cast (Iff.rfl : 13 * d ≤ 20 * a ↔ 13 * d ≤ 20 * a)
    rw [hcast]
    constructor <;> intro h <;> linarith
  have hB : d ≤ 4 * a ↔ (1 / 4 : ℚ) ≤ (a : ℚ) / (d : ℚ) := by
    rw [le_div_iff₀ hd']
    have hcast : d ≤ 4 * a ↔ (d : ℚ) ≤ 4 * (a : ℚ) := by
      exact_mod_cast (Iff.rfl : d ≤ 4 * a ↔ d ≤ 4 * a)
    rw [hcast]
    constructor <;> intro h <;> linarith
  change classifyNumerator a d = classification ((a : ℚ) / (d : ℚ))
  simp only [classifyNumerator, classification, hA, hB]

def labelCounts (labels : List ℕ) : ℕ × ℕ × ℕ :=
  (labels.count 0, labels.count 1, labels.count 2)

def labels (p q : ℤ) : List ℕ :=
  (List.range 80).map (fun i => classification (profile p q i))

def counts (p q : ℤ) : ℕ × ℕ × ℕ := labelCounts (labels p q)

def integerLabels (p q : ℤ) : List ℕ :=
  let d := scaledTerm p q 79
  (List.range 80).map (fun i => classifyNumerator (profileNumerator p q i) d)

theorem integerLabels_eq_labels (p q : ℤ) (hd : 0 < scaledTerm p q 79) :
    integerLabels p q = labels p q := by
  simp only [integerLabels, labels, classifyNumerator_eq p q _ hd]

theorem denominator_positive_k001 : 0 < scaledTerm 1 1000 79 := by decide +kernel
theorem denominator_positive_k004 : 0 < scaledTerm 1 250 79 := by decide +kernel
theorem denominator_positive_k016 : 0 < scaledTerm 2 125 79 := by decide +kernel

theorem solution_k001 : IsSolution 1 1000 (profile 1 1000) :=
  profile_solves 1 1000 (by decide) (ne_of_gt denominator_positive_k001)

theorem solution_k004 : IsSolution 1 250 (profile 1 250) :=
  profile_solves 1 250 (by decide) (ne_of_gt denominator_positive_k004)

theorem solution_k016 : IsSolution 2 125 (profile 2 125) :=
  profile_solves 2 125 (by decide) (ne_of_gt denominator_positive_k016)

theorem labels_k001 :
    labels 1 1000 = List.replicate 14 0 ++ List.replicate 28 1 ++ List.replicate 38 2 := by
  rw [← integerLabels_eq_labels 1 1000 denominator_positive_k001]
  decide +kernel

theorem labels_k004 :
    labels 1 250 = List.replicate 7 0 ++ List.replicate 15 1 ++ List.replicate 58 2 := by
  rw [← integerLabels_eq_labels 1 250 denominator_positive_k004]
  decide +kernel

theorem labels_k016 :
    labels 2 125 = List.replicate 4 0 ++ List.replicate 7 1 ++ List.replicate 69 2 := by
  rw [← integerLabels_eq_labels 2 125 denominator_positive_k016]
  decide +kernel

theorem counts_k001 : counts 1 1000 = (14, 28, 38) := by
  rw [counts, labels_k001]
  decide

theorem counts_k004 : counts 1 250 = (7, 15, 58) := by
  rw [counts, labels_k004]
  decide

theorem counts_k016 : counts 2 125 = (4, 7, 69) := by
  rw [counts, labels_k016]
  decide

theorem site39_k001 :
    (2699 / 10000 : ℚ) ≤ profile 1 1000 39 ∧ profile 1 1000 39 ≤ 2701 / 10000 := by
  decide +kernel

theorem site39_k004 :
    (843 / 10000 : ℚ) ≤ profile 1 250 39 ∧ profile 1 250 39 ≤ 845 / 10000 := by
  decide +kernel

theorem site39_k016 :
    (71 / 10000 : ℚ) ≤ profile 2 125 39 ∧ profile 2 125 39 ≤ 74 / 10000 := by
  decide +kernel

#print axioms profile_solves
#print axioms solution_unique
#print axioms solution_k001
#print axioms solution_k004
#print axioms solution_k016
#print axioms integerLabels_eq_labels
#print axioms labels_k001
#print axioms labels_k004
#print axioms labels_k016
#print axioms counts_k001
#print axioms counts_k004
#print axioms counts_k016
#print axioms site39_k001
#print axioms site39_k004
#print axioms site39_k016

end UAC.ToyDiffusion
