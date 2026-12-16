import Lean
import Formal.Fractal59.Catalogue.CycleCheck
import Formal.Fractal59.Catalogue.Models
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.WellFormed

/-!
# Catalogue · CycleCertificate

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

theorem catalogue_cycleCertificate (rule : Rule) (h : rule ∈ catalogue) :
    rule.CycleCertificate := by
  exact of_decide_eq_true ((List.all_eq_true.mp catalogue_cycle_check) rule h)

end Fractal59
