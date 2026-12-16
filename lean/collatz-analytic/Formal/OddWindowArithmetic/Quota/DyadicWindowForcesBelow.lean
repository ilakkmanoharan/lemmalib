import Init
import Formal.OddWindowArithmetic.Envelope.BelowOfEnvelope
import Formal.OddWindowArithmetic.Quota.Iterate
import Formal.OddWindowArithmetic.Quota.OddCount
import Formal.OddWindowArithmetic.Quota.RatioMargin
import Formal.OddWindowArithmetic.Quota.Shortcut
import Formal.OddWindowArithmetic.Quota.StepEstimate

/-!
# Quota · DyadicWindowForcesBelow

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzOddArithmetic

theorem dyadic_window_forces_below {x k : Nat}
    (hsize : x < 500 * 2 ^ k) (hodd : oddCount x (1200 * k) ≤ 756 * k) :
    ∃ j ≤ 1200 * k, iterate shortcut x j < 500 :=
  CollatzWindowArithmetic.below_of_envelope (y := iterate shortcut x) (o := oddCount x) (M := 500)
    (p := 756) (q := 1200) (k := k) rfl (fun i _ hi => CollatzOddArithmetic.Internal.step_estimate 500 x i hi)
    ratio_margin hsize hodd

end CollatzOddArithmetic
