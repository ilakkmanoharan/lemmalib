import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Ring.Parity
import Lean.Elab.Tactic.Omega
import CollatzArchive.TailDensity.Ordinary

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzTailDensity.lean#L18-L20
-/

namespace CollatzTailDensity
open Function

def evenCount (m x : ℕ) : ℕ :=
  ((Finset.range m).filter (fun i => ordinary^[i] x % 2 = 0)).card

end CollatzTailDensity
