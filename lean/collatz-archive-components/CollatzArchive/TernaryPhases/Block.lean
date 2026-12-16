import Lean

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L18-L20
-/

namespace TernaryPhaseGaps

/-- In shifted coordinates this is the block of four residue-2 steps then a contraction. -/
def Block (x y : Int) : Prop := 243*y = 256*x+162

end TernaryPhaseGaps
