import Lean
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.WellFormed

/-!
# Core · CycleEdges

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def Rule.CycleEdges (rule : Rule) : Prop :=
  rule.cycle.map rule.step = rule.cycle.drop 1 ++ rule.cycle.take 1

end Fractal59
