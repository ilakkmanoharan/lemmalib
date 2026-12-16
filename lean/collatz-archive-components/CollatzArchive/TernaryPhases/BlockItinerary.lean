import Lean
import CollatzArchive.TernaryPhases.Block
import CollatzArchive.TernaryPhases.BlockExact

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L30-L39
-/

namespace TernaryPhaseGaps

/-- Intermediate shifted states of the four expanding steps and the final contraction. -/
theorem block_itinerary {x y : Int} (h : Block x y) (hx : 2 ≤ x) :
    ∃ a b c d : Int,
      x % 3 = 0 ∧ a % 3 = 0 ∧ b % 3 = 0 ∧ c % 3 = 0 ∧ d % 3 = 1 ∧
      3*a = 4*x ∧ 3*b = 4*a ∧ 3*c = 4*b ∧ 3*d = 4*c ∧ 3*y = d+2 ∧
      x < a ∧ a < b ∧ b < c ∧ c < d ∧ x < y := by
  obtain ⟨u, hx', hy⟩ := (block_exact x y).mp h
  refine ⟨108*u, 144*u, 192*u, 256*u, ?_⟩
  omega

end TernaryPhaseGaps
