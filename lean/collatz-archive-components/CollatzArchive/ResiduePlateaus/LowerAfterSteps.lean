import Mathlib.Tactic.Ring
import CollatzArchive.ResiduePlateaus.Shortcut
import CollatzArchive.ResiduePlateaus.Value

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L55-L66
-/

namespace ResidueDescent

theorem lowerAfterSteps (j n : ℕ) : n ≤ 2^j*value j n := by
  induction j with
  | zero => simp [value]
  | succ j ih =>
    have h : value j n ≤ 2*shortcut (value j n) := by
      unfold shortcut
      split <;> omega
    calc
      n ≤ 2^j*value j n := ih
      _ ≤ 2^j*(2*shortcut (value j n)) := Nat.mul_le_mul_left _ h
      _ = 2^(j+1)*value (j+1) n := by rw [pow_succ, value]; ring

end ResidueDescent
