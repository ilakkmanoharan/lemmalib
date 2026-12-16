import Mathlib.Tactic.Ring

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L106-L112
-/

namespace ResidueDescent

theorem plateauRepresentative (m d : ℕ) (hd : 2*m ≤ d) :
    (2^(2*m)-1) % 2^d = 2^(2*m)-1 := by
  apply Nat.mod_eq_of_lt
  have hp := Nat.two_pow_pos (2*m)
  have hle : 2^(2*m) ≤ 2^d := Nat.pow_le_pow_right (by decide) hd
  omega

end ResidueDescent
