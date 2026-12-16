import Lean
import CollatzArchive.TernaryPhases.Block
import CollatzArchive.TernaryPhases.Run

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L68-L73
-/

namespace TernaryPhaseGaps

theorem append {m x y z} (h : Run m x y) (hb : Block y z) :
    Run (m+1) x z := by
  induction h with
  | nil => exact Run.cons hb (Run.nil z)
  | cons head tail ih => exact Run.cons head (ih hb)

end TernaryPhaseGaps
