import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule04

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule04 : Rule :=
  Fractal59.Rule.literal "Cantor dust" 4 #[1, 1, 5, 5]
    #[0, 2, 6, 8] [1, 2, 6, 11, 18, 26, 36, 9, 4]

def conjecture04 : Prop := rule04.UniversalCycleEntry

end Fractal59
