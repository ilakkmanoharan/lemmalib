import Init
import Formal.OddWindowArithmetic.Quota.Iterate
import Formal.OddWindowArithmetic.Quota.OddCount
import Formal.OddWindowArithmetic.Quota.Shortcut

/-!
# Quota · StepEstimate

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzOddArithmetic

theorem Internal.step_estimate (M x j : Nat) (hM : M ≤ iterate shortcut x j) :
    (oddCount x (j + 1) = oddCount x j ∧
      2 * iterate shortcut x (j + 1) = iterate shortcut x j) ∨
    (oddCount x (j + 1) = oddCount x j + 1 ∧
      (2 * M) * iterate shortcut x (j + 1) ≤ iterate shortcut x j * (3 * M + 1)) := by
  let y := iterate shortcut x j
  by_cases hy : y % 2 = 0
  · left
    constructor
    · change oddCount x j + (if y % 2 = 0 then 0 else 1) = oddCount x j
      simp [hy]
    · change 2 * shortcut y = y
      simp only [shortcut, if_pos hy]
      omega
  · right
    constructor
    · change oddCount x j + (if y % 2 = 0 then 0 else 1) = oddCount x j + 1
      rw [if_neg hy]
    · change (2 * M) * shortcut y ≤ y * (3 * M + 1)
      have hs : 2 * shortcut y = 3 * y + 1 := by
        simp only [shortcut, if_neg hy]
        omega
      calc
        _ = M * (2 * shortcut y) := by ac_rfl
        _ = M * (3 * y + 1) := by rw [hs]
        _ = 3 * M * y + M := by simp only [Nat.mul_add, Nat.mul_one]; ac_rfl
        _ ≤ 3 * M * y + y := Nat.add_le_add_left hM _
        _ = _ := by simp only [Nat.mul_add, Nat.mul_one]; ac_rfl

end CollatzOddArithmetic
