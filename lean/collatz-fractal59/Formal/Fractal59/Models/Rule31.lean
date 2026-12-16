import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule31

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule31 : Rule :=
  Fractal59.Rule.literal "Vicsek corners and center" 9 #[10, 1, 10, 1, 10, 1, 10, 1, 10]
    #[0, 2, 4, 2, 6, 4, 8, 4, 10] [2, 4, 6, 8, 10, 3]

def conjecture31 : Prop := rule31.UniversalCycleEntry

end Fractal59
