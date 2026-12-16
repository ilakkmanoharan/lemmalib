import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule10

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule10 : Rule :=
  Fractal59.Rule.literal "Gosper curve" 7 #[1, 2, 2, 1, 10, 5, 13]
    #[0, 15, 15, 14, 19, 12, 1] [2, 15, 19, 22, 21, 3, 14]

def conjecture10 : Prop := rule10.UniversalCycleEntry

end Fractal59
