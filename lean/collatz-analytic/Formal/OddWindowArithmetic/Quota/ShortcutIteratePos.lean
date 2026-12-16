import Init
import Formal.OddWindowArithmetic.Quota.Iterate
import Formal.OddWindowArithmetic.Quota.Shortcut

/-!
# Quota · ShortcutIteratePos

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzOddArithmetic

theorem Internal.shortcut_iterate_pos (x j : Nat) (hx : 0 < x) : 0 < iterate shortcut x j := by
  induction j with
  | zero => exact hx
  | succ j ih =>
    change 0 < shortcut (iterate shortcut x j)
    simp only [shortcut]
    split <;> omega

end CollatzOddArithmetic
