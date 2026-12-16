import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule17

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule17 : Rule :=
  Fractal59.Rule.literal "Two-by-five Cantor product" 10 #[1, 13, 10, 8, 4, 1, 6, 4, 8, 1]
    #[0, 17, 16, 1, 20, 9, 17, 12, 11, 14] [16, 23, 17]

def conjecture17 : Prop := rule17.UniversalCycleEntry

end Fractal59
