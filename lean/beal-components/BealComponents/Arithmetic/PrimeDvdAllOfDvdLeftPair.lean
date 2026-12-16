import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.NumberTheory.FLT.Basic

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem prime_dvd_all_of_dvd_left_pair
    {p a b c x y z : ℕ} (hp : Nat.Prime p)
    (ha : p ∣ a) (hb : p ∣ b) (hx : x ≠ 0) (hy : y ≠ 0)
    (heq : a ^ x + b ^ y = c ^ z) : p ∣ c := by
  have h : p ∣ c ^ z := heq ▸ dvd_add (dvd_pow ha hx) (dvd_pow hb hy)
  exact hp.dvd_of_dvd_pow h

end BealResearch
