import Lean
import CollatzArchive.TernaryMaps.TernaryStep
import CollatzArchive.TernaryMaps.Orbit

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/CollatzMaps.lean#L30-L33
-/

namespace LemmaPilot.Collatz

/-- Every positive seed reaches the distinguished ternary cycle at 4. -/
def ternaryEntryConjecture : Prop :=
  ∀ n : Nat, 0 < n → ∃ k : Nat, orbit ternaryStep k n = 4

end LemmaPilot.Collatz
