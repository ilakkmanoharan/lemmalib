import Init
import Formal.OddWindowArithmetic.Envelope.BelowOfEnvelope
import Formal.OddWindowArithmetic.Quota.Iterate
import Formal.OddWindowArithmetic.Quota.OddCount
import Formal.OddWindowArithmetic.Quota.RatioMarginAt
import Formal.OddWindowArithmetic.Quota.Shortcut
import Formal.OddWindowArithmetic.Quota.StepEstimate

/-!
# Quota · PositiveWindowForcesDescent

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzOddArithmetic

/-- Any nonempty window meeting the quota certifies strict descent from a seed at least 500. -/
theorem positive_window_forces_descent {x k : Nat}
    (hx : 500 ≤ x) (hk : 0 < k) (hodd : oddCount x (1200 * k) ≤ 756 * k) :
    ∃ j ≤ 1200 * k, iterate shortcut x j < x := by
  have hp : 1 < (2 : Nat) ^ k := Nat.one_lt_pow (by omega : k ≠ 0) (by decide : 1 < (2 : Nat))
  have hsize : x < x * 2 ^ k := by
    simpa using Nat.mul_lt_mul_of_pos_left hp (by omega : 0 < x)
  exact CollatzWindowArithmetic.below_of_envelope (y := iterate shortcut x) (o := oddCount x) (M := x)
    (p := 756) (q := 1200) (k := k) rfl (fun i _ hi => CollatzOddArithmetic.Internal.step_estimate x x i hi)
    (CollatzOddArithmetic.Internal.ratio_margin_at x hx) hsize hodd

end CollatzOddArithmetic
