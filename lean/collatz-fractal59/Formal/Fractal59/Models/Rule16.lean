import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule16

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule16 : Rule :=
  Fractal59.Rule.literal "Minkowski sausage" 8 #[1, 2, 1, 8, 1, 4, 3, 15]
    #[0, 4, 15, 2, 3, 10, 2, 3] [1, 4, 3, 2, 15, 18, 17, 8]

def conjecture16 : Prop := rule16.UniversalCycleEntry

end Fractal59
