import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Ring.Parity
import Lean.Elab.Tactic.Omega
import CollatzArchive.TailDensity.Ordinary

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzTailDensity.lean#L43-L45
-/

namespace CollatzTailDensity
open Function

theorem odd_step (x : ℕ) (h : x % 2 ≠ 0) : ordinary x = 3 * x + 1 :=
  if_neg (fun he => h (Nat.even_iff.mp he))

end CollatzTailDensity
