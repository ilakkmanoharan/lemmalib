import Lean
import Formal.Fractal59.Core.Iteration

/-!
# Core · WellFormed

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def Rule.WellFormed (rule : Rule) : Prop :=
  0 < rule.modulus ∧
    ∀ r : Fin rule.modulus, 0 < rule.a r.val ∧ (0 < r.val → 0 < rule.b r.val)

instance (rule : Rule) : Decidable rule.WellFormed := by
  unfold Rule.WellFormed
  infer_instance

end Fractal59
