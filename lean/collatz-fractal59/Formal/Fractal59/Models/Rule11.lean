import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule11

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule11 : Rule :=
  Fractal59.Rule.literal "Menger sponge" 20 #[1, 9, 31, 13, 32, 39, 6, 13, 7, 23, 1, 6, 16, 7, 39, 15, 3, 8, 7, 15]
    #[0, 18, 14, 8, 26, 33, 54, 53, 43, 10, 52, 13, 6, 58, 8, 46, 48, 37, 25, 21] [46, 66, 72, 54, 86, 78]

def conjecture11 : Prop := rule11.UniversalCycleEntry

end Fractal59
