import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Finite-time bounds for approximate predictive closure

Research programme by Ilakkuvaselvi Manoharan, Independent Researcher,
Naperville, Illinois, USA. ORCID: https://orcid.org/0009-0008-8073-5416.
Lean formalization drafted with Codex assistance.

UAC-034 treats nonexpansive stochastic updates. UAC-035 assumes strict
contraction of the macro update and derives geometric and uniform bounds.
The perturbation argument is classical. For related work on Markov kernel
sensitivity, see Mitrophanov (2005), DOI: 10.1239/jap/1134587812.
-/

open scoped BigOperators

noncomputable section

namespace UniverseAsComputation.ApproximateClosure

theorem linear_error_bound (e : ℕ → ℝ) (ε : ℝ)
    (hstep : ∀ n, e (n + 1) ≤ ε + e n) (n : ℕ) :
    e n ≤ e 0 + (n : ℝ) * ε := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc
      e (n + 1) ≤ ε + e n := hstep n
      _ ≤ ε + (e 0 + (n : ℝ) * ε) := add_le_add (le_refl ε) ih
      _ = e 0 + (↑(n + 1) : ℝ) * ε := by rw [Nat.cast_succ]; ring

theorem geometric_error_bound (e : ℕ → ℝ) (ε α : ℝ) (hα : 0 ≤ α)
    (hstep : ∀ n, e (n + 1) ≤ ε + α * e n) (n : ℕ) :
    e n ≤ α ^ n * e 0 + ε * (∑ j ∈ Finset.range n, α ^ j) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hsum :
        (∑ j ∈ Finset.range (n + 1), α ^ j) =
          α * (∑ j ∈ Finset.range n, α ^ j) + 1 := by
      rw [Finset.sum_range_succ', Finset.mul_sum, pow_zero]
      congr 1
      apply Finset.sum_congr rfl
      intro j _
      rw [pow_succ, mul_comm]
    calc
      e (n + 1) ≤ ε + α * e n := hstep n
      _ ≤ ε + α * (α ^ n * e 0 + ε * (∑ j ∈ Finset.range n, α ^ j)) :=
        add_le_add (le_refl ε) (mul_le_mul_of_nonneg_left ih hα)
      _ = α ^ (n + 1) * e 0 + ε * (∑ j ∈ Finset.range (n + 1), α ^ j) := by
        rw [hsum, pow_succ]
        ring

theorem geometric_budget_le (ε α : ℝ) (hε : 0 ≤ ε) (hα : 0 ≤ α)
    (hα_one : α < 1) (n : ℕ) :
    ε * (∑ j ∈ Finset.range n, α ^ j) ≤ ε / (1 - α) := by
  apply (le_div_iff₀ (sub_pos.mpr hα_one)).2
  rw [mul_assoc, geom_sum_mul_neg]
  calc
    ε * (1 - α ^ n) ≤ ε * 1 :=
      mul_le_mul_of_nonneg_left (sub_le_self 1 (pow_nonneg hα n)) hε
    _ = ε := mul_one ε

theorem uniform_error_bound (e : ℕ → ℝ) (ε α : ℝ)
    (hε : 0 ≤ ε) (hα : 0 ≤ α) (hα_one : α < 1)
    (hstep : ∀ n, e (n + 1) ≤ ε + α * e n) (n : ℕ) :
    e n ≤ α ^ n * e 0 + ε / (1 - α) :=
  (geometric_error_bound e ε α hα hstep n).trans
    (add_le_add (le_refl (α ^ n * e 0)) (geometric_budget_le ε α hε hα hα_one n))

/-- A real probability vector on a finite type. -/
def FiniteDistribution (X : Type*) [Fintype X] :=
  {p : X → ℝ // (∀ x, 0 ≤ p x) ∧ (∑ x, p x) = 1}

/-- Each row of a finite kernel is a normalized probability vector. -/
abbrev Kernel (X Y : Type*) [Fintype Y] := X → FiniteDistribution Y

section Finite

variable {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]

def step (p : FiniteDistribution X) (K : Kernel X Y) : FiniteDistribution Y :=
  ⟨fun y => ∑ x, p.val x * (K x).val y, by
    constructor
    · intro y
      exact Finset.sum_nonneg fun x _ => mul_nonneg (p.property.1 x) ((K x).property.1 y)
    · calc
        (∑ y, ∑ x, p.val x * (K x).val y) =
            ∑ x, ∑ y, p.val x * (K x).val y := Finset.sum_comm
        _ = ∑ x, p.val x := by
          apply Finset.sum_congr rfl
          intro x _
          rw [← Finset.mul_sum, (K x).property.2, mul_one]
        _ = 1 := p.property.2⟩

@[simp]
theorem step_apply (p : FiniteDistribution X) (K : Kernel X Y) (y : Y) :
    (step p K).val y = ∑ x, p.val x * (K x).val y := rfl

theorem step_assoc (p : FiniteDistribution X) (K : Kernel X Y) (L : Kernel Y Z) :
    step (step p K) L = step p (fun x => step (K x) L) := by
  apply Subtype.ext
  funext z
  simp only [step_apply]
  calc
    (∑ y, (∑ x, p.val x * (K x).val y) * (L y).val z) =
        ∑ y, ∑ x, p.val x * ((K x).val y * (L y).val z) := by
      simp only [Finset.sum_mul, mul_assoc]
    _ = ∑ x, ∑ y, p.val x * ((K x).val y * (L y).val z) := Finset.sum_comm
    _ = ∑ x, p.val x * (∑ y, (K x).val y * (L y).val z) := by
      simp only [Finset.mul_sum]

def point [DecidableEq X] (x : X) : FiniteDistribution X :=
  ⟨fun y => if y = x then 1 else 0, by
    constructor
    · intro y
      change 0 ≤ (if y = x then (1 : ℝ) else 0)
      split <;> norm_num
    · simp⟩

@[simp]
theorem point_step [DecidableEq X] (x : X) (K : Kernel X Y) :
    step (point x) K = K x := by
  apply Subtype.ext
  funext y
  change (step (point x) K).val y = (K x).val y
  rw [step_apply]
  simp [point, ite_mul]

def push [DecidableEq Y] (q : X → Y) (p : FiniteDistribution X) : FiniteDistribution Y :=
  step p (fun x => point (q x))

theorem push_step [DecidableEq Y] (q : X → Y)
    (p : FiniteDistribution X) (P : Kernel X X) :
    push q (step p P) = step p (fun x => push q (P x)) :=
  step_assoc p P (fun x => point (q x))

theorem step_push [DecidableEq Y] (q : X → Y)
    (p : FiniteDistribution X) (Q : Kernel Y Y) :
    step (push q p) Q = step p (fun x => Q (q x)) := by
  change step (step p (fun x => point (q x))) Q = _
  rw [step_assoc]
  simp only [point_step]

/-- Probability total variation, normalized to take values in `[0,1]`. -/
def tv (p q : FiniteDistribution X) : ℝ :=
  (∑ x, |p.val x - q.val x|) / 2

@[simp]
theorem tv_self (p : FiniteDistribution X) : tv p p = 0 := by simp [tv]

theorem tv_le_one (p q : FiniteDistribution X) : tv p q ≤ 1 := by
  unfold tv
  apply (div_le_iff₀ (by norm_num : (0 : ℝ) < 2)).2
  calc
    (∑ x, |p.val x - q.val x|) ≤ ∑ x, (p.val x + q.val x) := by
      apply Finset.sum_le_sum
      intro x _
      simpa only [sub_zero, zero_sub, abs_neg, abs_of_nonneg (p.property.1 x),
        abs_of_nonneg (q.property.1 x)] using abs_sub_le (p.val x) 0 (q.val x)
    _ = 1 * 2 := by rw [Finset.sum_add_distrib, p.property.2, q.property.2]; norm_num

theorem tv_triangle (p q r : FiniteDistribution X) : tv p r ≤ tv p q + tv q r := by
  unfold tv
  rw [← add_div]
  apply div_le_div_of_nonneg_right _ (by norm_num)
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_le_sum fun x _ => abs_sub_le (p.val x) (q.val x) (r.val x)

/-- A fixed probability mixture does not amplify a uniform row discrepancy. -/
theorem tv_step_rows (p : FiniteDistribution X) (K L : Kernel X Y) (ε : ℝ)
    (hrow : ∀ x, tv (K x) (L x) ≤ ε) : tv (step p K) (step p L) ≤ ε := by
  unfold tv at *
  simp only [step_apply]
  apply (div_le_iff₀ (by norm_num : (0 : ℝ) < 2)).2
  calc
    (∑ y, |(∑ x, p.val x * (K x).val y) - (∑ x, p.val x * (L x).val y)|) ≤
        ∑ y, ∑ x, p.val x * |(K x).val y - (L x).val y| := by
      apply Finset.sum_le_sum
      intro y _
      rw [← Finset.sum_sub_distrib]
      simp only [← mul_sub]
      have habs (x : X) : |p.val x| = p.val x := abs_of_nonneg (p.property.1 x)
      simpa only [abs_mul, habs] using
        Finset.abs_sum_le_sum_abs (fun x => p.val x * ((K x).val y - (L x).val y))
          Finset.univ
    _ = ∑ x, ∑ y, p.val x * |(K x).val y - (L x).val y| := Finset.sum_comm
    _ ≤ ∑ x, p.val x * (ε * 2) := by
      apply Finset.sum_le_sum
      intro x _
      rw [← Finset.mul_sum]
      exact mul_le_mul_of_nonneg_left
        ((div_le_iff₀ (by norm_num : (0 : ℝ) < 2)).1 (hrow x)) (p.property.1 x)
    _ = ε * 2 := by rw [← Finset.sum_mul, p.property.2, one_mul]

/-- A stochastic update is nonexpansive in probability total variation. -/
theorem tv_step_nonexpansive (p q : FiniteDistribution X) (K : Kernel X Y) :
    tv (step p K) (step q K) ≤ tv p q := by
  unfold tv
  simp only [step_apply]
  apply div_le_div_of_nonneg_right _ (by norm_num)
  calc
    (∑ y, |(∑ x, p.val x * (K x).val y) - (∑ x, q.val x * (K x).val y)|) ≤
        ∑ y, ∑ x, |p.val x - q.val x| * (K x).val y := by
      apply Finset.sum_le_sum
      intro y _
      rw [← Finset.sum_sub_distrib]
      simp only [← sub_mul]
      have hrow (x : X) : |(K x).val y| = (K x).val y := abs_of_nonneg ((K x).property.1 y)
      simpa only [abs_mul, hrow] using
        Finset.abs_sum_le_sum_abs (fun x => (p.val x - q.val x) * (K x).val y)
          Finset.univ
    _ = ∑ x, ∑ y, |p.val x - q.val x| * (K x).val y := Finset.sum_comm
    _ = ∑ x, |p.val x - q.val x| := by
      apply Finset.sum_congr rfl
      intro x _
      rw [← Finset.mul_sum, (K x).property.2, mul_one]

def evolve (p : FiniteDistribution X) (K : Kernel X X) : ℕ → FiniteDistribution X
  | 0 => p
  | n + 1 => step (evolve p K n) K

variable [DecidableEq Y]

theorem tv_one_step (q : X → Y) (P : Kernel X X) (Q : Kernel Y Y)
    (ε : ℝ) (hrow : ∀ x, tv (push q (P x)) (Q (q x)) ≤ ε)
    (p : FiniteDistribution X) :
    tv (push q (step p P)) (step (push q p) Q) ≤ ε := by
  rw [push_step, step_push]
  exact tv_step_rows p _ _ ε hrow

theorem tv_error_recurrence (q : X → Y) (P : Kernel X X) (Q : Kernel Y Y)
    (ε α : ℝ) (hrow : ∀ x, tv (push q (P x)) (Q (q x)) ≤ ε)
    (hcontract : ∀ p r, tv (step p Q) (step r Q) ≤ α * tv p r)
    (p : FiniteDistribution X) (r : FiniteDistribution Y) :
    tv (push q (step p P)) (step r Q) ≤ ε + α * tv (push q p) r :=
  (tv_triangle _ (step (push q p) Q) _).trans
    (add_le_add (tv_one_step q P Q ε hrow p) (hcontract _ _))

/-- UAC-034, allowing nonzero error in the initial coarse distribution. -/
theorem accumulated_tv_error (q : X → Y) (P : Kernel X X) (Q : Kernel Y Y)
    (ε : ℝ) (hrow : ∀ x, tv (push q (P x)) (Q (q x)) ≤ ε)
    (p : FiniteDistribution X) (r : FiniteDistribution Y) (n : ℕ) :
    tv (push q (evolve p P n)) (evolve r Q n) ≤
      min 1 (tv (push q p) r + (n : ℝ) * ε) := by
  refine le_min (tv_le_one _ _) ?_
  apply linear_error_bound (fun j => tv (push q (evolve p P j)) (evolve r Q j)) ε _ n
  intro j
  simpa only [evolve, one_mul] using
    tv_error_recurrence q P Q ε 1 hrow
      (fun a b => by simpa only [one_mul] using tv_step_nonexpansive a b Q)
      (evolve p P j) (evolve r Q j)

/-- UAC-034 with exact initial projection, as in the manuscript. -/
theorem accumulated_tv_error_exact_init (q : X → Y) (P : Kernel X X) (Q : Kernel Y Y)
    (ε : ℝ) (hrow : ∀ x, tv (push q (P x)) (Q (q x)) ≤ ε)
    (p : FiniteDistribution X) (n : ℕ) :
    tv (push q (evolve p P n)) (evolve (push q p) Q n) ≤ min 1 ((n : ℝ) * ε) := by
  simpa only [tv_self, zero_add] using accumulated_tv_error q P Q ε hrow p (push q p) n

/-- UAC-035 with explicit contraction instead of a claim that every kernel is strictly contractive. -/
theorem geometric_tv_error (q : X → Y) (P : Kernel X X) (Q : Kernel Y Y)
    (ε α : ℝ) (hα : 0 ≤ α) (hrow : ∀ x, tv (push q (P x)) (Q (q x)) ≤ ε)
    (hcontract : ∀ p r, tv (step p Q) (step r Q) ≤ α * tv p r)
    (p : FiniteDistribution X) (r : FiniteDistribution Y) (n : ℕ) :
    tv (push q (evolve p P n)) (evolve r Q n) ≤
      α ^ n * tv (push q p) r + ε * (∑ j ∈ Finset.range n, α ^ j) := by
  exact geometric_error_bound
    (fun j => tv (push q (evolve p P j)) (evolve r Q j)) ε α hα
    (fun j => tv_error_recurrence q P Q ε α hrow hcontract (evolve p P j) (evolve r Q j))
    n

/-- UAC-035 with a horizon-independent cap on the accumulated defect. -/
theorem uniform_tv_error (q : X → Y) (P : Kernel X X) (Q : Kernel Y Y)
    (ε α : ℝ) (hε : 0 ≤ ε) (hα : 0 ≤ α) (hα_one : α < 1)
    (hrow : ∀ x, tv (push q (P x)) (Q (q x)) ≤ ε)
    (hcontract : ∀ p r, tv (step p Q) (step r Q) ≤ α * tv p r)
    (p : FiniteDistribution X) (r : FiniteDistribution Y) (n : ℕ) :
    tv (push q (evolve p P n)) (evolve r Q n) ≤ α ^ n * tv (push q p) r + ε / (1 - α) := by
  exact uniform_error_bound
    (fun j => tv (push q (evolve p P j)) (evolve r Q j)) ε α hε hα hα_one
    (fun j => tv_error_recurrence q P Q ε α hrow hcontract (evolve p P j) (evolve r Q j))
    n

end Finite

end UniverseAsComputation.ApproximateClosure

#print axioms UniverseAsComputation.ApproximateClosure.linear_error_bound
#print axioms UniverseAsComputation.ApproximateClosure.geometric_error_bound
#print axioms UniverseAsComputation.ApproximateClosure.geometric_budget_le
#print axioms UniverseAsComputation.ApproximateClosure.uniform_error_bound
#print axioms UniverseAsComputation.ApproximateClosure.tv_step_rows
#print axioms UniverseAsComputation.ApproximateClosure.tv_step_nonexpansive
#print axioms UniverseAsComputation.ApproximateClosure.tv_one_step
#print axioms UniverseAsComputation.ApproximateClosure.accumulated_tv_error
#print axioms UniverseAsComputation.ApproximateClosure.accumulated_tv_error_exact_init
#print axioms UniverseAsComputation.ApproximateClosure.geometric_tv_error
#print axioms UniverseAsComputation.ApproximateClosure.uniform_tv_error
