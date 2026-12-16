import Lean
import CollatzArchive.TernaryMaps.Orbit

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/CollatzMaps.lean#L34-L39
-/

namespace LemmaPilot.Collatz

theorem orbit_add (step : Nat → Nat) (i j n : Nat) :
    orbit step (i + j) n = orbit step j (orbit step i n) := by
  induction j with
  | zero => rfl
  | succ j ih => exact congrArg step ih

end LemmaPilot.Collatz
