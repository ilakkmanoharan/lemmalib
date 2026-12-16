import Lean
import Formal.Fractal59.Catalogue.Models
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.WellFormed

/-!
# Catalogue · ContainsOneCount

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

theorem catalogue_containsOne_count :
    (catalogue.filter (fun rule => rule.cycle.contains 1)).length = 29 := by native_decide

end Fractal59
