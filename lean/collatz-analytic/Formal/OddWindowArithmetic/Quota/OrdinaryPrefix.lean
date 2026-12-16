import Init
import Formal.OddWindowArithmetic.Quota.Iterate
import Formal.OddWindowArithmetic.Quota.IterateAdd
import Formal.OddWindowArithmetic.Quota.OddCount
import Formal.OddWindowArithmetic.Quota.Ordinary
import Formal.OddWindowArithmetic.Quota.Shortcut

/-!
# Quota · OrdinaryPrefix

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzOddArithmetic

theorem ordinary_prefix (x j : Nat) :
    iterate ordinary x (j + oddCount x j) = iterate shortcut x j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    let y := iterate shortcut x j
    by_cases hy : y % 2 = 0
    · have ht : j + 1 + oddCount x (j + 1) = (j + oddCount x j) + 1 := by
        change j + 1 + (oddCount x j + (if y % 2 = 0 then 0 else 1)) = _
        rw [if_pos hy]
        omega
      rw [ht, iterate_add, ih]
      change ordinary y = shortcut y
      simp [ordinary, shortcut, hy]
    · have he : (3 * y + 1) % 2 = 0 := by omega
      have ho : ordinary y = 3 * y + 1 := by simp [ordinary, hy]
      have ht : j + 1 + oddCount x (j + 1) = (j + oddCount x j) + 2 := by
        change j + 1 + (oddCount x j + (if y % 2 = 0 then 0 else 1)) = _
        rw [if_neg hy]
        omega
      rw [ht, iterate_add, ih]
      change ordinary (ordinary y) = shortcut y
      rw [ho]
      simp [ordinary, shortcut, he, hy]

end CollatzOddArithmetic
