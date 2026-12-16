import CollatzArchive.RepeatedResidue.Coprime

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L38-L46
-/

namespace RepeatedResidue
local notation "ℤ" => Int
local notation "ℕ" => Nat

structure System where
  modulus : ℤ
  modulus_ne_zero : modulus ≠ 0
  multiplier : ℤ → ℤ
  offset : ℤ → ℤ
  step : ℤ → ℤ
  coprime : ∀ r, Coprime (multiplier r) modulus
  step_eq : ∀ n, modulus * step n = multiplier (n % modulus) * n + offset (n % modulus)

end RepeatedResidue
