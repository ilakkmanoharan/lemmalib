import Lean

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/CollatzMaps.lean#L15-L20
-/

namespace LemmaPilot.Collatz

/-- The map G in Manoharan's Ternary Seven-Cycle Conjecture. -/
def ternaryStep (n : Nat) : Nat :=
  if n % 3 = 0 then n / 3
  else if n % 3 = 1 then (4 * n + 8) / 3
  else (4 * n + 1) / 3

end LemmaPilot.Collatz
