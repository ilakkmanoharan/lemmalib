import Init
import Formal.OddWindowArithmetic.Quota.OddCount

/-!
# Quota · PositiveOddWindow

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzOddArithmetic

/-- A sufficient parity condition for the ordinary map on all positive seeds. -/
def PositiveOddWindow : Prop :=
  ∀ x : Nat, 500 ≤ x → ∃ k : Nat, 0 < k ∧ oddCount x (1200 * k) ≤ 756 * k

end CollatzOddArithmetic
