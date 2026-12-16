import CollatzArchive.RepeatedResidue.Coprime
import CollatzArchive.RepeatedResidue.CoprimeSymm
import CollatzArchive.RepeatedResidue.CoprimeDvdOfDvdMulLeft
import CollatzArchive.RepeatedResidue.System
import CollatzArchive.RepeatedResidue.SystemState
import CollatzArchive.RepeatedResidue.CoprimePowerLeft

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L66-L110
-/

namespace RepeatedResidue
local notation "ℤ" => Int
local notation "ℕ" => Nat

theorem block_residues_iff (S : System) (x y : ℤ) (p q k : ℕ) :
    (∀ t < k, S.state x (p + t) % S.modulus = S.state y (q + t) % S.modulus) ↔
      S.modulus ^ k ∣ S.state y q - S.state x p := by
  induction k generalizing p q with
  | zero => simp
  | succ k ih =>
    have step_gap (head : S.state x p % S.modulus = S.state y q % S.modulus) :
        S.modulus * (S.state y (q + 1) - S.state x (p + 1)) =
          S.multiplier (S.state x p % S.modulus) * (S.state y q - S.state x p) := by
      simp only [System.state, Int.mul_sub, S.step_eq, ← head]
      grind
    constructor
    · intro sameLabels
      have head : S.state x p % S.modulus = S.state y q % S.modulus := by
        simpa using sameLabels 0 (Nat.succ_pos k)
      have rest := (ih (p + 1) (q + 1)).mp (by
        intro t ht
        simpa only [show p + 1 + t = p + (t + 1) by omega,
          show q + 1 + t = q + (t + 1) by omega] using sameLabels (t + 1) (by omega))
      have scaled : S.modulus ^ (k + 1) ∣
          S.modulus * (S.state y (q + 1) - S.state x (p + 1)) := by
        rw [Int.pow_succ']
        exact Int.mul_dvd_mul_left _ rest
      rw [step_gap head] at scaled
      exact (coprime_power_left (S.coprime _).symm (k + 1)).dvd_of_dvd_mul_left scaled
    · intro difference
      have oneDvd : S.modulus ∣ S.modulus ^ (k + 1) := ⟨S.modulus ^ k, Int.pow_succ' _ _⟩
      have head : S.state x p % S.modulus = S.state y q % S.modulus := by
        symm
        apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
        exact Int.emod_eq_zero_of_dvd (Int.dvd_trans oneDvd difference)
      have scaled : S.modulus ^ (k + 1) ∣
          S.modulus * (S.state y (q + 1) - S.state x (p + 1)) := by
        rw [step_gap head]
        exact Int.dvd_mul_of_dvd_right difference
      rw [Int.pow_succ'] at scaled
      have tail := (ih (p + 1) (q + 1)).mpr
        (Int.dvd_of_mul_dvd_mul_left S.modulus_ne_zero scaled)
      intro t ht
      cases t with
      | zero => simpa using head
      | succ t =>
        simpa only [show p + 1 + t = p + (t + 1) by omega,
          show q + 1 + t = q + (t + 1) by omega] using tail t (by omega)

end RepeatedResidue
