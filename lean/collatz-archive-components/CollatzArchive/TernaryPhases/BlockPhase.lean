import Lean
import CollatzArchive.TernaryPhases.EvenPhase
import CollatzArchive.TernaryPhases.Block

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L40-L45
-/

namespace TernaryPhaseGaps

theorem block_phase {x y : Int} (h : Block x y) :
    y % 7 = evenPhase (x % 7) := by
  unfold Block at h
  unfold evenPhase
  omega

end TernaryPhaseGaps
