import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule09

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule09 : Rule :=
  Fractal59.Rule.literal "Pentaflake" 6 #[1, 4, 7, 2, 3, 7]
    #[0, 16, 5, 8, 3, 10] [1, 16, 9, 10, 6]

def conjecture09 : Prop := rule09.UniversalCycleEntry

end Fractal59
