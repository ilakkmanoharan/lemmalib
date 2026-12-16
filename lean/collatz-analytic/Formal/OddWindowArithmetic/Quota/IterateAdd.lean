import Init
import Formal.OddWindowArithmetic.Quota.Iterate

/-!
# Quota · IterateAdd

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzOddArithmetic

theorem iterate_add (step : Nat → Nat) (x a b : Nat) :
    iterate step x (a + b) = iterate step (iterate step x a) b := by
  induction b with
  | zero => rfl
  | succ b ih =>
    change step (iterate step x (a + b)) = step (iterate step (iterate step x a) b)
    exact congrArg step ih

end CollatzOddArithmetic
