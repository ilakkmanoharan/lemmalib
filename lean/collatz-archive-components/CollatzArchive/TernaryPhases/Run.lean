import Lean
import CollatzArchive.TernaryPhases.Block

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L50-L53
-/

namespace TernaryPhaseGaps

inductive Run : Nat → Int → Int → Prop where
  | nil (x : Int) : Run 0 x x
  | cons {m x y z} : Block x y → Run m y z → Run (m+1) x z

end TernaryPhaseGaps
