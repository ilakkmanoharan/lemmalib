import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed
import Formal.Fractal59.Models.DeletedCells

/-!
# Models · Rule39

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def rule39 : Rule :=
  deletedCells 7

def conjecture39 : Prop := rule39.UniversalCycleEntry

end Fractal59
