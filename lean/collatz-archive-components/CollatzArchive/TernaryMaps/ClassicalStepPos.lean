import Lean
import CollatzArchive.TernaryMaps.ClassicalStep

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/CollatzMaps.lean#L40-L43
-/

namespace LemmaPilot.Collatz

theorem classicalStep_pos (n : Nat) (hn : 0 < n) : 0 < classicalStep n := by
  unfold classicalStep
  split <;> omega

end LemmaPilot.Collatz
