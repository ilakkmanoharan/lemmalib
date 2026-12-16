import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule54

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule54 : Rule :=
  Fractal59.Rule.literal "Fibonacci-word curve" 13 #[1, 14, 1, 1, 14, 1, 14, 1, 1, 14, 1, 1, 14]
    #[0, 2, 1, 1, 5, 1, 7, 1, 1, 10, 1, 1, 13] [1, 2]

def conjecture54 : Prop := rule54.UniversalCycleEntry

end Fractal59
