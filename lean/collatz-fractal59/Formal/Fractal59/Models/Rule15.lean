import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule15

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule15 : Rule :=
  Fractal59.Rule.literal "Sierpiński hexagon" 6 #[1, 4, 2, 11, 1, 6]
    #[0, 8, 9, 4, 6, 1] [2, 9, 15, 26, 17, 13, 16, 8, 11, 7, 12]

def conjecture15 : Prop := rule15.UniversalCycleEntry

end Fractal59
