import Lean
import CollatzArchive.TernaryPhases.Block

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L21-L29
-/

namespace TernaryPhaseGaps

theorem block_exact (x y : Int) :
    Block x y ↔ ∃ u : Int, x = 81*u ∧ 3*y = 256*u+2 := by
  unfold Block
  constructor
  · intro h
    refine ⟨x/81, ?_, ?_⟩ <;> omega
  · rintro ⟨u, hx, hy⟩
    omega

end TernaryPhaseGaps
