import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule08

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule08 : Rule :=
  Fractal59.Rule.literal "Three-of-four Cantor product" 9 #[1, 2, 17, 2, 7, 10, 11, 16, 1]
    #[0, 3, 5, 6, 9, 7, 13, 14, 5] [5, 7, 14, 17, 6, 13, 16, 30, 12, 8]

def conjecture08 : Prop := rule08.UniversalCycleEntry

end Fractal59
