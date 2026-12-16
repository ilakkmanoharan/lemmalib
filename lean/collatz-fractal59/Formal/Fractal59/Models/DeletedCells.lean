import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.UniversalCycleEntry
import Formal.Fractal59.Core.WellFormed

/-!
# Models · DeletedCells

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def Internal.middleDigits : Nat → Nat → Nat
  | 0, _ => 0
  | d + 1, r => (if r % 3 = 1 then 1 else 0) + Fractal59.Internal.middleDigits d (r / 3)

def deletedCells (d : Nat) : Rule :=
  let m := 3 ^ d
  let h := (m - 1) / 2
  let last := 5 * 3 ^ (d - 2)
  let expands := fun r => 2 ≤ Fractal59.Internal.middleDigits d r
  ⟨s!"Deleted cells d={d}", m,
    (fun r => if expands r then m + 1 else 1),
    (fun r => if r = 0 then 0 else if expands r then r + 1 else h),
    (List.range (last + 1 - h)).map (h + ·)⟩

def deletedCellsFamilyConjecture : Prop :=
  ∀ d : Nat, 2 ≤ d → (deletedCells d).UniversalCycleEntry

end Fractal59
