import Mathlib.Data.Tree.Basic

namespace SatCatalogue.BinaryTreeEvidence

variable {State : Type*}

/-- Expand both children to a prescribed depth. The transition can inspect the current state,
so distinct branches can choose different variables. -/
def fullExpansion (next : State → Bool → State) : ℕ → State → BinaryTree State
  | 0, _ => .nil
  | depth + 1, state =>
    .node state (fullExpansion next depth (next state false))
      (fullExpansion next depth (next state true))

theorem fullExpansion_height (next : State → Bool → State) (depth : ℕ) (state : State) :
    (fullExpansion next depth state).height = depth := by
  induction depth generalizing state with
  | zero => rfl
  | succ depth ih => simp [fullExpansion, ih]

theorem fullExpansion_numLeaves (next : State → Bool → State) (depth : ℕ) (state : State) :
    (fullExpansion next depth state).numLeaves = 2 ^ depth := by
  induction depth generalizing state with
  | zero => rfl
  | succ depth ih => simp [fullExpansion, ih, Nat.pow_succ, Nat.mul_two]

end SatCatalogue.BinaryTreeEvidence
