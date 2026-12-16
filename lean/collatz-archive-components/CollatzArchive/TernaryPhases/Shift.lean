import Lean
import CollatzArchive.TernaryPhases.Block
import CollatzArchive.TernaryPhases.Run

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L54-L67
-/

namespace TernaryPhaseGaps

theorem shift {m x y} (h : Run m x y) (t : Int) :
    Run m (x + 243^m*t) (y + 256^m*t) := by
  induction h generalizing t with
  | nil x => simpa using Run.nil (x+t)
  | @cons m x y z hb hr ih =>
    rw [Int.pow_succ]
    apply Run.cons (y := y + 243^m*(256*t))
    · unfold Block at *
      rw [Int.mul_add, Int.mul_add]
      have assoc : 243*(243^m*(256*t)) = 256*(243^m*243*t) := by ac_rfl
      omega
    · rw [Int.pow_succ]
      simpa [Int.mul_assoc] using ih (256*t)

end TernaryPhaseGaps
