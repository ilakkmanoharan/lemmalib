import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Lean.Elab.Tactic.Omega
import CollatzArchive.HalvingBlocks.Ordinary
import CollatzArchive.HalvingBlocks.Orbit

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean#L33-L40
-/

namespace CollatzFoundations

theorem orbit_add (n i j : ℕ) :
    orbit n (i + j) = orbit (orbit n i) j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    change ordinary (orbit n (i + j)) = ordinary (orbit (orbit n i) j)
    rw [ih]

end CollatzFoundations
