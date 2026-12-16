import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Logic.Function.Iterate
import Lean.Elab.Tactic.Omega
import CollatzArchive.FourBlockRigidity.Allowed
import CollatzArchive.FourBlockRigidity.Block
import CollatzArchive.FourBlockRigidity.Survives
import CollatzArchive.FourBlockRigidity.FinalGap
import CollatzArchive.FourBlockRigidity.MidpointPropagates

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L97-L114
-/

namespace CollatzFourBlock

theorem surviving_progression_gap (b a d : ℕ) (ha : survives (b + 1) a)
    (hb : survives (b + 1) (a + d)) (hc : survives (b + 1) (a + 2 * d)) :
    4 * 32 ^ b ∣ d := by
  induction b generalizing a d with
  | zero => simpa using final_gap a d ha.1 hb.1 hc.1
  | succ b ih =>
    obtain ⟨q, hq, hmiddle, hright⟩ := midpoint_propagates a d
      ⟨ha.1, ha.2.1, trivial⟩ ⟨hb.1, hb.2.1, trivial⟩ ⟨hc.1, hc.2.1, trivial⟩
    have hgap : 4 * 32 ^ b ∣ 81 * q :=
      ih (block a) (81 * q) ha.2 (hmiddle ▸ hb.2) (hright ▸ hc.2)
    have hcop : Nat.Coprime (4 * 32 ^ b) 81 :=
      (by decide : Nat.Coprime 4 81).mul_left
        ((by decide : Nat.Coprime 32 81).pow_left b)
    obtain ⟨z, hz⟩ := hcop.dvd_of_dvd_mul_left hgap
    refine ⟨z, ?_⟩
    rw [hq, hz, pow_succ]
    ac_rfl

end CollatzFourBlock
