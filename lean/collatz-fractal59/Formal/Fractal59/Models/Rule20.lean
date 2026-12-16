import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule20

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule20 : Rule :=
  Fractal59.Rule.literal "Eleven-of-thirteen Cantor set" 11 #[1, 11, 5, 12, 7, 1, 2, 3, 9, 4, 11]
    #[0, 22, 17, 15, 17, 3, 7, 20, 1, 14, 8] [3, 15, 24, 27, 5]

def conjecture20 : Prop := rule20.UniversalCycleEntry

end Fractal59
