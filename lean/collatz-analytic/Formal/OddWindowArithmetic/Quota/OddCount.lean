import Init
import Formal.OddWindowArithmetic.Quota.Iterate
import Formal.OddWindowArithmetic.Quota.Shortcut

/-!
# Quota · OddCount

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzOddArithmetic

def oddCount (x : Nat) : Nat → Nat
  | 0 => 0
  | j + 1 => oddCount x j + (if iterate shortcut x j % 2 = 0 then 0 else 1)

end CollatzOddArithmetic
