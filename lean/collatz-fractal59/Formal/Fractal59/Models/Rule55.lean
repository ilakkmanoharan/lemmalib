import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule55

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule55 : Rule :=
  Fractal59.Rule.literal "Paperfolding dragon" 16 #[1, 17, 17, 1, 17, 17, 1, 1, 17, 17, 17, 1, 1, 17, 1, 1]
    #[0, 2, 3, 8, 5, 6, 8, 8, 9, 10, 11, 8, 8, 14, 8, 8] [8, 9, 10, 11]

def conjecture55 : Prop := rule55.UniversalCycleEntry

end Fractal59
