import Init
import Formal.OddWindowArithmetic.Envelope.SequenceEnvelope
import Formal.OddWindowArithmetic.Quota.Iterate
import Formal.OddWindowArithmetic.Quota.OddCount
import Formal.OddWindowArithmetic.Quota.Shortcut
import Formal.OddWindowArithmetic.Quota.StepEstimate

/-!
# Quota · ShortcutEnvelope

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzOddArithmetic

/-- Pointwise integer orbit-product upper bound. -/
theorem shortcut_envelope (M x j : Nat) (hM : ∀ i < j, M ≤ iterate shortcut x i) :
    iterate shortcut x j * (2 ^ j * M ^ oddCount x j) ≤ x * (3 * M + 1) ^ oddCount x j :=
  CollatzWindowArithmetic.sequence_envelope M j (iterate shortcut x) (oddCount x) rfl
    (fun i hi => CollatzOddArithmetic.Internal.step_estimate M x i (hM i hi))

end CollatzOddArithmetic
