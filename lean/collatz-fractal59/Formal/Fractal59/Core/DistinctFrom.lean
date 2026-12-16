import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.WellFormed

/-!
# Core · DistinctFrom

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def Rule.DistinctFrom (left right : Rule) : Prop :=
  let multiple := max 1 (left.modulus * right.modulus)
  left.step multiple ≠ right.step multiple ∨
    ∃ k : Fin 64, left.step (k.val + 1) ≠ right.step (k.val + 1)

instance (left right : Rule) : Decidable (left.DistinctFrom right) := by
  unfold Rule.DistinctFrom
  infer_instance

end Fractal59
