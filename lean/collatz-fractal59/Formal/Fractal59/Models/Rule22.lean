import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule22

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule22 : Rule :=
  Fractal59.Rule.literal "Three-by-five Cantor product" 15 #[1, 4, 5, 5, 14, 3, 11, 29, 5, 12, 3, 3, 11, 6, 7]
    #[0, 11, 11, 25, 2, 19, 12, 19, 9, 1, 12, 17, 13, 7, 26] [1, 11, 17, 16, 15]

def conjecture22 : Prop := rule22.UniversalCycleEntry

end Fractal59
