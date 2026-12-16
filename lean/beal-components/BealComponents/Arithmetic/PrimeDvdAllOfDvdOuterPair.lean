import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.NumberTheory.FLT.Basic

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem prime_dvd_all_of_dvd_outer_pair
    {p a b c x y z : ℕ} (hp : Nat.Prime p)
    (ha : p ∣ a) (hc : p ∣ c) (hx : x ≠ 0) (hz : z ≠ 0)
    (heq : a ^ x + b ^ y = c ^ z) : p ∣ b := by
  have hs : p ∣ a ^ x + b ^ y := heq.symm ▸ dvd_pow hc hz
  exact hp.dvd_of_dvd_pow ((Nat.dvd_add_iff_right (dvd_pow ha hx)).mpr hs)

end BealResearch
