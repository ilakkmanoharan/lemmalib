import Fractal59
import HilbertOctantBasin

namespace HilbertOctant

private theorem catalogue_step (n : ℕ) : Fractal59.rule30.step n = step n := by
  change #[1, 9, 8, 8, 8, 8, 8, 8][n % 8]! * (n / 8) +
    #[0, 3, 8, 8, 8, 8, 8, 8][n % 8]! = step n
  have hr : n % 8 = 0 ∨ n % 8 = 1 ∨ n % 8 = 2 ∨ n % 8 = 3 ∨
      n % 8 = 4 ∨ n % 8 = 5 ∨ n % 8 = 6 ∨ n % 8 = 7 := by omega
  rcases hr with hr | hr | hr | hr | hr | hr | hr | hr <;> simp [step, hr]

private theorem catalogue_iterate (f : ℕ → ℕ) (k n : ℕ) :
    Fractal59.iterate f k n = f^[k] n := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih =>
    rw [Fractal59.iterate, Function.iterate_succ_apply, ih]

/-- The strict initial basin for the exact published Hilbert octant rule. -/
theorem catalogue_basin (n : ℕ) (hn : 0 < n) (hupper : n < 8 ^ 18 - 15) :
    ∃ k : ℕ, Fractal59.iterate Fractal59.rule30.step k n ∈ Fractal59.rule30.cycle := by
  obtain ⟨k, hk⟩ := exists_iterate_mem_cycle_of_lt n hn hupper
  refine ⟨k, ?_⟩
  rw [catalogue_iterate, show Fractal59.rule30.step = step from funext catalogue_step]
  exact hk

#print axioms catalogue_basin

end HilbertOctant
