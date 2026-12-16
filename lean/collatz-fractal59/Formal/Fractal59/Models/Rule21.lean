import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule21

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule21 : Rule :=
  Fractal59.Rule.literal "Thirteen-of-fifteen Cantor set" 13 #[1, 8, 2, 6, 2, 8, 16, 5, 1, 6, 1, 7, 6]
    #[0, 15, 19, 6, 17, 1, 23, 13, 1, 13, 4, 18, 6] [1, 15, 21, 2, 19, 39, 3, 6, 23, 5]

def conjecture21 : Prop := rule21.UniversalCycleEntry

end Fractal59
