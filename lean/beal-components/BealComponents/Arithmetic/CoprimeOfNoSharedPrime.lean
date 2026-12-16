import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.NumberTheory.FLT.Basic

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem Internal.coprime_of_no_shared_prime {a b : ℕ}
    (h : ∀ p, Nat.Prime p → p ∣ a → p ∣ b → False) : a.Coprime b := by
  change a.gcd b = 1
  by_contra hne
  have hp := Nat.minFac_prime hne
  have hd := Nat.minFac_dvd (a.gcd b)
  exact h _ hp (dvd_trans hd (Nat.gcd_dvd_left a b)) (dvd_trans hd (Nat.gcd_dvd_right a b))

end BealResearch
