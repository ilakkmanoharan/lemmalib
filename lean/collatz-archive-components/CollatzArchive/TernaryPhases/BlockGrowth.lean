import Lean
import CollatzArchive.TernaryPhases.Block

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L46-L49
-/

namespace TernaryPhaseGaps

theorem block_growth {x y : Int} (h : Block x y) (hx : 2 ≤ x) : x < y := by
  unfold Block at h
  omega

end TernaryPhaseGaps
