import Init
import Formal.OddWindowArithmetic.Quota.RatioMargin

/-!
# SmallOrbit · RatioMargin

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzSmallOrbit

theorem ratio_margin : (3 : Nat) ^ 63 * 1000 ^ 100 < 2 ^ 100 * 999 ^ 100 := by
  decide

end CollatzSmallOrbit
