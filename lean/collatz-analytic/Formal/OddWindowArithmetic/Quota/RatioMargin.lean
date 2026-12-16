import Init

/-!
# Quota · RatioMargin

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzOddArithmetic

set_option maxHeartbeats 0 in
/-- The exact ratio holds for the 1200-step block and the 756-odd quota. -/
theorem ratio_margin : 2 * (1501 : Nat) ^ 756 ≤ 2 ^ 1200 * 500 ^ 756 := by
  decide

end CollatzOddArithmetic
