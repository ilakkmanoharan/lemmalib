import Lean
import Formal.Fractal59.Core.CycleEdges
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.WellFormed

/-!
# Core · CycleCertificate

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def Rule.CycleCertificate (rule : Rule) : Prop :=
  rule.cycle ≠ [] ∧
  rule.cycle.all (fun n => decide (0 < n)) = true ∧
  rule.cycle.Nodup ∧
  rule.CycleEdges ∧
  iterate rule.step rule.cycle.length rule.cycle.head! = rule.cycle.head! ∧
  trace rule.step rule.cycle.length rule.cycle.head! = rule.cycle

instance (rule : Rule) : Decidable rule.CycleCertificate := by
  unfold Rule.CycleCertificate Rule.CycleEdges
  infer_instance

end Fractal59
