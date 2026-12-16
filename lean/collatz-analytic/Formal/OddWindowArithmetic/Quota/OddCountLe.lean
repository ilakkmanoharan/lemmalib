import Init
import Formal.OddWindowArithmetic.Quota.OddCount

/-!
# Quota · OddCountLe

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzOddArithmetic

theorem Internal.oddCount_le (x j : Nat) : oddCount x j ≤ j := by
  induction j with
  | zero => exact Nat.le_refl _
  | succ j ih =>
    simp only [oddCount]
    split <;> omega

end CollatzOddArithmetic
