import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule19

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule19 : Rule :=
  Fractal59.Rule.literal "Four-by-five Cantor product" 20 #[1, 8, 14, 10, 23, 1, 9, 3, 13, 6, 1, 12, 20, 15, 9, 13, 5, 5, 6, 17]
    #[0, 16, 33, 11, 36, 14, 7, 39, 26, 14, 17, 32, 4, 9, 31, 38, 35, 14, 23, 15] [16, 35, 51, 56, 45]

def conjecture19 : Prop := rule19.UniversalCycleEntry

end Fractal59
