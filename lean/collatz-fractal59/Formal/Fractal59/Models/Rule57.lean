import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule57

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule57 : Rule :=
  Fractal59.Rule.literal "Rauzy substitution" 7 #[1, 8, 1, 15, 1, 8, 1]
    #[0, 2, 3, 7, 3, 6, 3] [1, 2, 3, 7]

def conjecture57 : Prop := rule57.UniversalCycleEntry

end Fractal59
