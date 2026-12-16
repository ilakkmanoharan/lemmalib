import Lean
import Formal.Fractal59.Core.Iteration

/-!
# Core · TraceGetElemEqSome

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

theorem trace_getElem?_eq_some (f : Nat → Nat) (k n j : Nat) (hj : j < k) :
    (trace f k n)[j]? = some (iterate f j n) := by
  induction k generalizing n j with
  | zero => omega
  | succ k ih =>
      cases j with
      | zero => rfl
      | succ j => exact ih (f n) j (Nat.lt_of_succ_lt_succ hj)

end Fractal59
