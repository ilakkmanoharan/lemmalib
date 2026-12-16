import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.NumberTheory.FLT.Basic

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem power_shadow {a n d : ℕ} (hd : d ∣ n) :
    ∃ a' : ℕ, (a' ^ d = a ^ n) ∧ (a ≠ 0 → a' ≠ 0) := by
  obtain ⟨k, rfl⟩ := hd
  exact ⟨a ^ k, by rw [← pow_mul, Nat.mul_comm], fun ha => pow_ne_zero _ ha⟩

end BealResearch
