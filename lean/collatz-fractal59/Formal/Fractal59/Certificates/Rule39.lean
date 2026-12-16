import Lean
import Formal.Fractal59.Catalogue.CycleCertificate
import Formal.Fractal59.Catalogue.Models
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.WellFormed
import Formal.Fractal59.Models.Rule39

/-!
# Certificates · Rule39

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

theorem rule39_certificate : rule39.CycleCertificate :=
  catalogue_cycleCertificate rule39 (by simp [catalogue])

end Fractal59
