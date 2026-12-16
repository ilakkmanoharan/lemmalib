import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule23

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule23 : Rule :=
  Fractal59.Rule.literal "Four-by-four Cantor product" 16 #[1, 5, 6, 2, 10, 5, 3, 23, 3, 7, 3, 16, 1, 2, 13, 10]
    #[0, 19, 10, 18, 21, 3, 21, 6, 4, 29, 16, 1, 28, 1, 5, 7] [4, 21, 8]

def conjecture23 : Prop := rule23.UniversalCycleEntry

end Fractal59
