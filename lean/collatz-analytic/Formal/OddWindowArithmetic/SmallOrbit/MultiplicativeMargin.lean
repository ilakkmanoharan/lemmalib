import Init

/-!
# SmallOrbit · MultiplicativeMargin

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzSmallOrbit

theorem multiplicative_margin : (1501 : Nat) ^ 63 < 2 ^ 100 * 500 ^ 63 := by
  decide

end CollatzSmallOrbit
