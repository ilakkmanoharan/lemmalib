import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Logic.Function.Iterate
import Lean.Elab.Tactic.Omega
import CollatzArchive.FourBlockRigidity.Shortcut
import CollatzArchive.FourBlockRigidity.Multiplier
import CollatzArchive.FourBlockRigidity.ShortcutLift

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L39-L48
-/

namespace CollatzFourBlock

theorem iterate_lift (k n q : ℕ) :
    shortcut^[k] (n + 2 ^ k * q) = shortcut^[k] n + multiplier k n * q := by
  induction k generalizing n q with
  | zero => simp [multiplier]
  | succ k ih =>
    rw [show 2 ^ (k + 1) * q = 2 * (2 ^ k * q) by rw [pow_succ]; ac_rfl]
    rw [Function.iterate_succ_apply, Function.iterate_succ_apply, shortcut_lift,
      Nat.mul_left_comm (if n % 2 = 0 then 1 else 3), ih]
    simp only [multiplier, Nat.mul_assoc]

end CollatzFourBlock
