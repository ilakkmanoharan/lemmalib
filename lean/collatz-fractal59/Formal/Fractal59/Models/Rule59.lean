import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule59

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule59 : Rule :=
  Fractal59.Rule.literal "Koch turns at two scales" 16 #[1, 1, 17, 1, 1, 1, 17, 1, 33, 1, 17, 1, 1, 1, 17, 1]
    #[0, 8, 3, 8, 8, 8, 7, 8, 17, 8, 11, 8, 8, 8, 15, 8] [8, 17, 9]

def conjecture59 : Prop := rule59.UniversalCycleEntry

end Fractal59
