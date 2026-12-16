import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Ring.Parity
import Lean.Elab.Tactic.Omega

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzTailDensity.lean#L10-L11
-/

namespace CollatzTailDensity
open Function

def ordinary (x : ℕ) : ℕ := if Even x then x / 2 else 3 * x + 1

end CollatzTailDensity
