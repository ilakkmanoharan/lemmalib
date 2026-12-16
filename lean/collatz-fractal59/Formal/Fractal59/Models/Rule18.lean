import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule18

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule18 : Rule :=
  Fractal59.Rule.literal "Three-by-four Cantor product" 12 #[1, 1, 8, 12, 17, 5, 4, 3, 10, 5, 1, 5]
    #[0, 9, 1, 1, 8, 16, 3, 5, 17, 8, 3, 1] [1, 9, 8, 17, 21, 13, 10, 3]

def conjecture18 : Prop := rule18.UniversalCycleEntry

end Fractal59
