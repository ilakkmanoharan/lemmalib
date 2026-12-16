import Lean

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L74-L82
-/

namespace TernaryPhaseGaps

theorem power_inverse (m : Nat) : (256^m*187^m : Int)%243 = 1 := by
  induction m with
  | zero => decide
  | succ m ih =>
    rw [Int.pow_succ, Int.pow_succ]
    have assoc : (256^m*256*(187^m*187) : Int) = (256^m*187^m)*(256*187) := by ac_rfl
    rw [assoc, Int.mul_emod, ih]
    decide

end TernaryPhaseGaps
