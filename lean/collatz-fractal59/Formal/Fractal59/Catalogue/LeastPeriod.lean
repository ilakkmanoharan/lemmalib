import Lean
import Formal.Fractal59.Catalogue.CycleCertificate
import Formal.Fractal59.Catalogue.Models
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.RuleLeastPeriodOfCertificate
import Formal.Fractal59.Core.WellFormed

/-!
# Catalogue · LeastPeriod

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

theorem catalogue_leastPeriod (rule : Rule) (h : rule ∈ catalogue) :
    0 < rule.cycle.length ∧
      iterate rule.step rule.cycle.length rule.cycle.head! = rule.cycle.head! ∧
      ∀ j : Nat, 0 < j → j < rule.cycle.length →
        iterate rule.step j rule.cycle.head! ≠ rule.cycle.head! :=
  rule.leastPeriod_of_certificate (catalogue_cycleCertificate rule h)

end Fractal59
