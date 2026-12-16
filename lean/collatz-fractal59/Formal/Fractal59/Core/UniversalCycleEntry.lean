import Lean
import Formal.Fractal59.Core.Iteration

/-!
# Core · UniversalCycleEntry

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def Rule.UniversalCycleEntry (rule : Rule) : Prop :=
  ∀ n : Nat, 0 < n → ∃ k : Nat, iterate rule.step k n ∈ rule.cycle

end Fractal59
