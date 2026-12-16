import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule27

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule27 : Rule :=
  Fractal59.Rule.literal "17-of-35 Cantor" 17 #[1, 21, 4, 15, 12, 7, 8, 8, 2, 4, 4, 7, 3, 15, 7, 14, 5]
    #[0, 16, 14, 34, 28, 2, 19, 6, 5, 33, 28, 14, 7, 4, 28, 3, 11] [18, 37, 64, 49, 31, 35, 58, 30, 19]

def conjecture27 : Prop := rule27.UniversalCycleEntry

end Fractal59
