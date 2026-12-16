import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule30

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule30 : Rule :=
  Fractal59.Rule.literal "Hilbert octant" 8 #[1, 9, 8, 8, 8, 8, 8, 8]
    #[0, 3, 8, 8, 8, 8, 8, 8] [1, 3, 8]

def conjecture30 : Prop := rule30.UniversalCycleEntry

end Fractal59
