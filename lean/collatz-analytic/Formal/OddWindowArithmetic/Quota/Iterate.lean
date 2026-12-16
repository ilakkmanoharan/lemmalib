import Init

/-!
# Quota · Iterate

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzOddArithmetic

def iterate (step : Nat → Nat) (x : Nat) : Nat → Nat
  | 0 => x
  | j + 1 => step (iterate step x j)

end CollatzOddArithmetic
