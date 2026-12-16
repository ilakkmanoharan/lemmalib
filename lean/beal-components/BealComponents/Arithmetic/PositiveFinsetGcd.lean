import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.NumberTheory.FLT.Basic

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem Internal.positive_finset_gcd {a b c : ℕ} (ha : a ≠ 0) :
    0 < Finset.gcd {a, b, c} id := by
  apply Nat.pos_of_ne_zero
  intro hz
  have hd : Finset.gcd {a, b, c} id ∣ a := Finset.gcd_dvd (by simp)
  exact ha (by simpa [hz] using hd)

end BealResearch
