import Lean
import CollatzArchive.TernaryMaps.TernaryStep

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/CollatzMaps.lean#L44-L49
-/

namespace LemmaPilot.Collatz

theorem ternaryStep_pos (n : Nat) (hn : 0 < n) : 0 < ternaryStep n := by
  unfold ternaryStep
  split
  · omega
  · split <;> omega

end LemmaPilot.Collatz
