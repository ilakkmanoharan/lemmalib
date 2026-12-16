import Lean
import CollatzArchive.TernaryMaps.Orbit

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/CollatzMaps.lean#L50-L55
-/

namespace LemmaPilot.Collatz

theorem orbit_pos {step : Nat → Nat} (step_pos : ∀ n, 0 < n → 0 < step n)
    (k n : Nat) (hn : 0 < n) : 0 < orbit step k n := by
  induction k with
  | zero => exact hn
  | succ k ih => exact step_pos _ ih

end LemmaPilot.Collatz
