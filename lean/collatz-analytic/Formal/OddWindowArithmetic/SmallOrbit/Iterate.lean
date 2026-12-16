import Init
import Formal.OddWindowArithmetic.Quota.Iterate
import Formal.OddWindowArithmetic.Quota.Shortcut
import Formal.OddWindowArithmetic.SmallOrbit.Shortcut

/-!
# SmallOrbit · Iterate

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzSmallOrbit

def iterate (n : Nat) : Nat → Nat
  | 0 => n
  | t + 1 => shortcut (iterate n t)

end CollatzSmallOrbit
