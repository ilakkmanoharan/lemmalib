import Lean
import CollatzArchive.TernaryPhases.Block
import CollatzArchive.TernaryPhases.Run
import CollatzArchive.TernaryPhases.Shift
import CollatzArchive.TernaryPhases.Append
import CollatzArchive.TernaryPhases.PowerInverse

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L83-L127
-/

namespace TernaryPhaseGaps

theorem arbitrary_five_step_blocks (m : Nat) (c B : Int) :
    ∃ x y : Int, B ≤ x ∧ x % 7 = c % 7 ∧ Run m x y := by
  induction m with
  | zero =>
    refine ⟨c+7*(max 0 (B-c)), c+7*(max 0 (B-c)), ?_, ?_, Run.nil _⟩
    · omega
    · omega
  | succ m ih =>
    obtain ⟨x,y,_,hc,hr⟩ := ih
    let t := 139*187^m*(81-y)
    have inv : (256^m*7*(139*187^m) : Int)%243 = 1 := by
      have assoc : (256^m*7*(139*187^m) : Int) = (256^m*187^m)*(7*139) := by ac_rfl
      rw [assoc, Int.mul_emod, power_inverse]
      decide
    have ht : (256^m*(7*t))%243 = (81-y)%243 := by
      dsimp [t]
      have assoc : (256^m*(7*(139*187^m*(81-y))) : Int) =
          (256^m*7*(139*187^m))*(81-y) := by ac_rfl
      rw [assoc, Int.mul_emod, inv, Int.one_mul, Int.emod_emod]
    let Y := y+256^m*(7*t)
    have hy : Y%243 = 81 := by dsimp [Y]; omega
    let X := x+243^m*(7*t)
    have hx : X%7 = c%7 := by
      dsimp [X]
      have assoc : (243^m*(7*t) : Int) = (243^m*t)*7 := by ac_rfl
      rw [assoc]
      omega
    have hblock : Block Y ((256*Y+162)/243) := by
      unfold Block
      omega
    have first : Run (m+1) X ((256*Y+162)/243) := append (shift hr (7*t)) hblock
    let u := 7*(max 0 (B-X))
    have up : 0 ≤ u := by dsimp [u]; omega
    have powpos : (1 : Int) ≤ 243^(m+1) := by
      exact Int.add_one_le_iff.mpr (Int.pow_pos (by decide))
    refine ⟨X+243^(m+1)*u, _, ?_, ?_, shift first u⟩
    · have hmul := Int.mul_le_mul_of_nonneg_right powpos up
      dsimp [u] at *
      omega
    · dsimp [u]
      have assoc : (243^(m+1)*(7*max 0 (B-X)) : Int) =
          (243^(m+1)*max 0 (B-X))*7 := by ac_rfl
      rw [assoc]
      omega

end TernaryPhaseGaps
