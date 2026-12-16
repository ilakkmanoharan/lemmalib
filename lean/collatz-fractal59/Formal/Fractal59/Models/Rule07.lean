import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.Literal
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · Rule07

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule07 : Rule :=
  Fractal59.Rule.literal "Sierpiński carpet" 8 #[1, 3, 1, 1, 11, 9, 5, 5]
    #[0, 7, 5, 7, 6, 6, 8, 5] [1, 7, 5, 6, 8]

def conjecture07 : Prop := rule07.UniversalCycleEntry

end Fractal59
