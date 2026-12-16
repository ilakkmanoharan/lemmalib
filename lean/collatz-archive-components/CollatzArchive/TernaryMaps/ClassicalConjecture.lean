import Lean
import CollatzArchive.TernaryMaps.ClassicalStep
import CollatzArchive.TernaryMaps.Orbit

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/CollatzMaps.lean#L26-L29
-/

namespace LemmaPilot.Collatz

/-- Every positive seed reaches 1 under ordinary Collatz iteration. -/
def classicalConjecture : Prop :=
  ∀ n : Nat, 0 < n → ∃ k : Nat, orbit classicalStep k n = 1

end LemmaPilot.Collatz
