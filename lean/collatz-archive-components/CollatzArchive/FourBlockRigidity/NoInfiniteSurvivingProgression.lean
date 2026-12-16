import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Logic.Function.Iterate
import Lean.Elab.Tactic.Omega
import CollatzArchive.FourBlockRigidity.Survives
import CollatzArchive.FourBlockRigidity.SurvivingProgressionGap

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L115-L127
-/

namespace CollatzFourBlock

theorem no_infinite_surviving_progression (a d : ℕ) (hd : 0 < d)
    (ha : ∀ b, survives b a) (hb : ∀ b, survives b (a + d))
    (hc : ∀ b, survives b (a + 2 * d)) : False := by
  have hpow : ∀ b : ℕ, b + 1 ≤ 32 ^ b := by
    intro b
    induction b with
    | zero => decide
    | succ b ih => rw [pow_succ]; omega
  have hdiv := surviving_progression_gap d a d (ha (d + 1)) (hb (d + 1)) (hc (d + 1))
  have hle := Nat.le_of_dvd hd hdiv
  have hbound := hpow d
  omega

end CollatzFourBlock
