import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule53

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule53 : Rule :=
  Fractal59.Rule.literal "Pascal cells modulo 3" 9 #[10, 1, 1, 10, 10, 1, 10, 19, 10]
    #[0, 3, 3, 4, 5, 3, 7, 15, 9] [3, 4, 5]

def conjecture53 : Prop := rule53.UniversalCycleEntry

end Fractal59
