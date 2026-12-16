import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule05

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule05 : Rule :=
  Fractal59.Rule.literal "Vicsek fractal" 5 #[1, 7, 8, 9, 1]
    #[0, 6, 9, 8, 5] [1, 6, 13, 26, 41, 62, 105, 21, 34, 11, 20, 4, 5]

def conjecture05 : Prop := rule05.UniversalCycleEntry

end Fractal59
