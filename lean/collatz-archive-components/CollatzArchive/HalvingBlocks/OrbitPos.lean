import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Lean.Elab.Tactic.Omega
import CollatzArchive.HalvingBlocks.Ordinary
import CollatzArchive.HalvingBlocks.Orbit

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean#L25-L32
-/

namespace CollatzFoundations

theorem orbit_pos (n k : ℕ) (hn : 0 < n) : 0 < orbit n k := by
  induction k with
  | zero => exact hn
  | succ k ih =>
    change 0 < ordinary (orbit n k)
    unfold ordinary
    split <;> omega

end CollatzFoundations
