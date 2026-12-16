import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule14

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule14 : Rule :=
  Fractal59.Rule.literal "Sierpiński pentagon" 5 #[1, 9, 3, 3, 1]
    #[0, 8, 7, 4, 9] [2, 7, 10]

def conjecture14 : Prop := rule14.UniversalCycleEntry

end Fractal59
