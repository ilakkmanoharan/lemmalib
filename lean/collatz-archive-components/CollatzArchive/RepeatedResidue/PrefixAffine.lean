import CollatzArchive.RepeatedResidue.System
import CollatzArchive.RepeatedResidue.SystemState
import CollatzArchive.RepeatedResidue.SystemPrefixMultiplier
import CollatzArchive.RepeatedResidue.SystemPrefixOffset

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L111-L127
-/

namespace RepeatedResidue
local notation "ℤ" => Int
local notation "ℕ" => Nat

theorem prefix_affine (S : System) (seed : ℤ) (k : ℕ) :
    S.modulus ^ k * S.state seed k = S.prefixMultiplier seed k * seed + S.prefixOffset seed k := by
  induction k with
  | zero => simp [System.state, System.prefixOffset, System.prefixMultiplier]
  | succ k ih =>
    calc
      S.modulus ^ (k + 1) * S.state seed (k + 1) =
          S.modulus ^ k * (S.modulus * S.step (S.state seed k)) := by
        simp only [System.state, Int.pow_succ, Int.mul_assoc]
      _ = S.multiplier (S.state seed k % S.modulus) *
            (S.modulus ^ k * S.state seed k) +
          S.offset (S.state seed k % S.modulus) * S.modulus ^ k := by rw [S.step_eq]; grind
      _ = S.prefixMultiplier seed (k + 1) * seed + S.prefixOffset seed (k + 1) := by
        rw [ih]
        simp only [System.prefixMultiplier, System.prefixOffset]
        grind

end RepeatedResidue
