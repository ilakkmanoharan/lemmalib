import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule58

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule58 : Rule :=
  Fractal59.Rule.literal "Sierpinski tetrahedron omitted-corner weights" 8 #[1, 1, 1, 9, 1, 9, 9, 17]
    #[0, 3, 3, 4, 3, 6, 7, 15] [3, 4]

def conjecture58 : Prop := rule58.UniversalCycleEntry

end Fractal59
