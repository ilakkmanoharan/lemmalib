import Mathlib.Data.Tree.Basic

namespace BinaryTree

/-- A binary tree of height `h` has at most `2 ^ h` leaves. -/
theorem numLeaves_le_two_pow_height {α : Type*} (t : BinaryTree α) :
    t.numLeaves ≤ 2 ^ t.height := by
  induction t with
  | nil => simp
  | node _ left right ihLeft ihRight =>
    simp only [numLeaves, height, Nat.pow_succ, Nat.mul_two]
    exact Nat.add_le_add
      (Nat.le_trans ihLeft (Nat.pow_le_pow_right (by decide) (Nat.le_max_left _ _)))
      (Nat.le_trans ihRight (Nat.pow_le_pow_right (by decide) (Nat.le_max_right _ _)))

end BinaryTree
