import Mathlib.Tactic.Ring
import CollatzArchive.ResiduePlateaus.Shortcut
import CollatzArchive.ResiduePlateaus.Multiplier
import CollatzArchive.ResiduePlateaus.Value
import CollatzArchive.ResiduePlateaus.Coefficient

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L27-L46
-/

namespace ResidueDescent

theorem allOdd (k t : ℕ) (ht : 0 < t) :
    value k (2^k*t-1) = 3^k*t-1 ∧ coefficient k (2^k*t-1) = 3^k := by
  induction k generalizing t with
  | zero => simp [value, coefficient]
  | succ k ih =>
    have hp : 2^(k+1)*t = 2^k*(2*t) := by rw [pow_succ]; ring
    obtain ⟨hv, hc⟩ := ih (2*t) (by omega)
    rw [hp, value, coefficient, hv, hc]
    have he : 3^k*(2*t)=2*(3^k*t) := by ring
    rw [he]
    have hpos : 0 < 3^k*t := Nat.mul_pos (Nat.pow_pos (by decide)) ht
    have hodd : (2*(3^k*t)-1)%2 ≠ 0 := by omega
    have hr : 3^(k+1)*t = 3*(3^k*t) := by rw [pow_succ]; ring
    unfold shortcut multiplier
    simp only [if_neg hodd]
    constructor
    · rw [hr]
      omega
    · rw [pow_succ, Nat.mul_comm]

end ResidueDescent
