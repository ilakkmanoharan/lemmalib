import Lean

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/CollatzMaps.lean#L21-L25
-/

namespace LemmaPilot.Collatz

/-- The state after exactly k updates under step. -/
def orbit (step : Nat → Nat) : Nat → Nat → Nat
  | 0, n => n
  | k + 1, n => step (orbit step k n)

end LemmaPilot.Collatz
