import Lean
import CollatzArchive.TernaryPhases.EvenPhase
import CollatzArchive.TernaryPhases.OddPhase

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L13-L17
-/

namespace TernaryPhaseGaps

theorem phase_cycles :
    [0,3,4,2,6,5].map evenPhase = [3,4,2,6,5,0] ∧ evenPhase 1 = 1 ∧
    [0,3,2].map oddPhase = [3,2,0] ∧
    [1,5,6].map oddPhase = [5,6,1] ∧ oddPhase 4 = 4 := by decide

end TernaryPhaseGaps
