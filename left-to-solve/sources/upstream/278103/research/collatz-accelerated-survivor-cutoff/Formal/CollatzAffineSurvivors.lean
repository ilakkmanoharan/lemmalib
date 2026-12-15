import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Lean.Elab.Tactic.Omega

/-!
# Odd-to-odd Collatz affine cutoffs

Ilakkuvaselvi Manoharan
Independent Researcher, Naperville, Illinois, USA
ORCID 0009-0008-8073-5416

OpenAI Codex assisted with drafting and formalization.
Run in the Left to Solve Codespace with `lake env lean CollatzAffineSurvivors.lean`.
-/

namespace CollatzFoundations

def halvings (a : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => halvings a k + a k

def offset (a : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => 3 * offset a k + 2 ^ halvings a k

/-- The exact integer identity uses only the relation defining an odd-to-odd step. -/
theorem affine_orbit (x a : ℕ → ℕ) (hstep : ∀ i, 2 ^ a i * x (i + 1) = 3 * x i + 1)
    (k : ℕ) : 2 ^ halvings a k * x k = 3 ^ k * x 0 + offset a k := by
  induction k with
  | zero => simp [halvings, offset]
  | succ k ih =>
    calc
      2 ^ halvings a (k + 1) * x (k + 1) =
          2 ^ halvings a k * (2 ^ a k * x (k + 1)) := by
            simp only [halvings, pow_add, Nat.mul_assoc]
      _ = 3 * (2 ^ halvings a k * x k) + 2 ^ halvings a k := by rw [hstep k]; ring
      _ = 3 ^ (k + 1) * x 0 + offset a (k + 1) := by
        rw [ih]
        simp only [offset, pow_succ]
        ring

/-- A prefix can be tested for survival without dividing by powers of two. -/
theorem survives_affine_iff (x a : ℕ → ℕ)
    (hstep : ∀ i, 2 ^ a i * x (i + 1) = 3 * x i + 1) (k : ℕ) :
    x 0 ≤ x k ↔ 2 ^ halvings a k * x 0 ≤ 3 ^ k * x 0 + offset a k := by
  rw [← affine_orbit x a hstep k]
  exact ⟨fun h => Nat.mul_le_mul_left _ h,
    fun h => Nat.le_of_mul_le_mul_left h (by positivity)⟩

/-- In a cylinder with smaller multiplicative numerator, surviving that endpoint
places an upper bound on the starting value. -/
theorem contracting_prefix_cutoff (x a : ℕ → ℕ)
    (hstep : ∀ i, 2 ^ a i * x (i + 1) = 3 * x i + 1) (k : ℕ)
    (hcontract : 3 ^ k ≤ 2 ^ halvings a k) :
    x 0 ≤ x k ↔ (2 ^ halvings a k - 3 ^ k) * x 0 ≤ offset a k := by
  have hmul : 2 ^ halvings a k * x 0 =
      (2 ^ halvings a k - 3 ^ k) * x 0 + 3 ^ k * x 0 := by
    rw [← Nat.add_mul, Nat.sub_add_cancel hcontract]
  rw [survives_affine_iff x a hstep k, hmul]
  omega

private theorem scaled_prefix_bound (x a : ℕ → ℕ)
    (hstep : ∀ i, 2 ^ a i * x (i + 1) = 3 * x i + 1) (k : ℕ)
    (hfloor : ∀ i < k, 1000 ≤ x i) :
    (1000 ^ k * 2 ^ halvings a k) * x k ≤ 3001 ^ k * x 0 := by
  induction k with
  | zero => simp [halvings]
  | succ k ih =>
    have hlocal : 1000 * (3 * x k + 1) ≤ 3001 * x k := by
      have hk := hfloor k (by omega)
      omega
    have hprefix := ih (fun i hi => hfloor i (by omega))
    calc
      (1000 ^ (k + 1) * 2 ^ halvings a (k + 1)) * x (k + 1) =
          (1000 ^ k * 2 ^ halvings a k) * (1000 * (2 ^ a k * x (k + 1))) := by
        simp only [halvings, pow_add, pow_one]
        ring
      _ ≤ (1000 ^ k * 2 ^ halvings a k) * (3001 * x k) := by
        apply Nat.mul_le_mul_left
        rwa [hstep k]
      _ = 3001 * ((1000 ^ k * 2 ^ halvings a k) * x k) := by ring
      _ ≤ 3001 * (3001 ^ k * x 0) := Nat.mul_le_mul_left _ hprefix
      _ = 3001 ^ (k + 1) * x 0 := by rw [pow_succ]; ring

/-- The integer 3001/1000 budget forces descent somewhere in the prefix. -/
theorem threshold_forces_prefix_descent (x a : ℕ → ℕ)
    (hstep : ∀ i, 2 ^ a i * x (i + 1) = 3 * x i + 1) (k : ℕ)
    (hseed : 1000 ≤ x 0) (hbudget : 3001 ^ k < 2 ^ halvings a k * 1000 ^ k) :
    ∃ i ≤ k, x i < x 0 := by
  by_contra! h
  have hbound := scaled_prefix_bound x a hstep k
    (fun i hi => hseed.trans (h i (Nat.le_of_lt hi)))
  have hfactor : 3001 ^ k < 1000 ^ k * 2 ^ halvings a k := by
    simpa only [Nat.mul_comm] using hbudget
  have hstrict := Nat.mul_lt_mul_of_pos_right hfactor (show 0 < x 0 by omega)
  have hcompare := Nat.mul_le_mul_left (1000 ^ k * 2 ^ halvings a k) (h k (Nat.le_refl k))
  exact (Nat.not_lt_of_ge (hcompare.trans hbound)) hstrict

end CollatzFoundations

#print axioms CollatzFoundations.affine_orbit
#print axioms CollatzFoundations.survives_affine_iff
#print axioms CollatzFoundations.contracting_prefix_cutoff
#print axioms CollatzFoundations.threshold_forces_prefix_descent
