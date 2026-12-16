import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · ThueMorse

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def Internal.binaryWeight : Nat → Nat → Nat
  | 0, _ => 0
  | d + 1, r => r % 2 + Fractal59.Internal.binaryWeight d (r / 2)

def thueMorse (d : Nat) : Rule :=
  let m := 2 ^ d
  let expands := fun r => Fractal59.Internal.binaryWeight d r % 2 = 1
  ⟨s!"Thue-Morse d={d}", m,
    (fun r => if expands r then m + 1 else 1),
    (fun r => if r = 0 then 0 else if expands r then r + 1 else 1),
    [1, 2, 3]⟩

def thueMorseFamilyConjecture : Prop :=
  ∀ d : Nat, 2 ≤ d → (thueMorse d).UniversalCycleEntry

end Fractal59
