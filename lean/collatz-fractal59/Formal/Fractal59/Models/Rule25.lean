import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule25

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule25 : Rule :=
  Fractal59.Rule.literal "Revised Peano" 9 #[1, 11, 5, 4, 7, 2, 8, 5, 4]
    #[0, 11, 13, 9, 3, 3, 2, 6, 7] [2, 13, 10, 22, 17, 11, 18]

def conjecture25 : Prop := rule25.UniversalCycleEntry

end Fractal59
