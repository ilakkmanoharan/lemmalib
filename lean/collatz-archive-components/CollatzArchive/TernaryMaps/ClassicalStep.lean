import Lean

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/CollatzMaps.lean#L7-L10
-/

namespace LemmaPilot.Collatz

/-- The ordinary Collatz step. -/
def classicalStep (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else 3 * n + 1

end LemmaPilot.Collatz
