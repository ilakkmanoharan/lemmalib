import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule52

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule52 : Rule :=
  Fractal59.Rule.literal "Bedford-McMullen carpet" 6 #[7, 7, 7, 1, 7, 1]
    #[0, 2, 3, 1, 5, 1] [1, 2, 3]

def conjecture52 : Prop := rule52.UniversalCycleEntry

end Fractal59
