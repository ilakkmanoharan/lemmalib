import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule24

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule24 : Rule :=
  Fractal59.Rule.literal "Quadratic Koch" 5 #[1, 7, 3, 2, 4]
    #[0, 7, 9, 5, 1] [1, 7, 12, 15, 3, 5]

def conjecture24 : Prop := rule24.UniversalCycleEntry

end Fractal59
