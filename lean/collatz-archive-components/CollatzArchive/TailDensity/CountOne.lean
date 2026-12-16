import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Ring.Parity
import Lean.Elab.Tactic.Omega
import CollatzArchive.TailDensity.Ordinary
import CollatzArchive.TailDensity.EvenCount

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzTailDensity.lean#L36-L39
-/

namespace CollatzTailDensity
open Function

theorem count_one (x : ℕ) :
    evenCount 1 x = (if x % 2 = 0 then 1 else 0) := by
  rw [evenCount, Finset.card_filter, Finset.sum_range_one, Function.iterate_zero_apply]

end CollatzTailDensity
