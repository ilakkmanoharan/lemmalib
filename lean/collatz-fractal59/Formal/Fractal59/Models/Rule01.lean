import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule01

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule01 : Rule :=
  Fractal59.Rule.literal "Ternary seven-cycle" 3 #[1, 4, 4]
    #[0, 4, 3] [4, 8, 11, 15, 5, 7, 12]

def conjecture01 : Prop := rule01.UniversalCycleEntry

end Fractal59
