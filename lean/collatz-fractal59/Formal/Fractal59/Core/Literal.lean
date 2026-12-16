import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.WellFormed

/-!
# Core · Literal

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def Rule.literal (name : String) (m : Nat) (a b : Array Nat) (cycle : List Nat) : Rule :=
  ⟨name, m, (fun r => a[r]!), (fun r => b[r]!), cycle⟩

end Fractal59
