import ParityWord
import Descent

/-!
# Finite parity precision and descent

Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA
ORCID 0009-0008-8073-5416

This file extends the author's pinned finite parity-word formalization.
OpenAI Codex assisted with the Lean formalization.
-/

open Function

namespace UniverseAsComputation.SymbolicCollatz

open CollatzParityWord

/-- UAC-086. Initial congruence gives equal parity words and each iterate keeps
    the remaining residue precision. -/
theorem finiteParityPrecision {k n m : ℕ} (h : n ≡ m [MOD 2 ^ k]) :
    parityWord k n = parityWord k m ∧
      ∀ j ≤ k, shortcutCollatz^[j] n ≡ shortcutCollatz^[j] m [MOD 2 ^ (k - j)] := by
  refine ⟨(parity_eq_iff_modEq k n m).2 h, ?_⟩
  intro j hj
  obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le hj
  have hwords := (parity_eq_iff_modEq (j + r) n m).2 h
  have hprefix := congrArg (List.take j) hwords
  rw [parityWord_prefix j (j + r) n hj, parityWord_prefix j (j + r) m hj] at hprefix
  rw [parityWord_append j r n, parityWord_append j r m, hprefix] at hwords
  have hsuffix := (List.append_right_inj (parityWord j m)).mp hwords
  simpa only [Nat.add_sub_cancel_left] using
    (parity_eq_iff_modEq r (shortcutCollatz^[j] n) (shortcutCollatz^[j] m)).1 hsuffix

/-- UAC-087. Every positive modulus exponent admits positive representatives
    whose matching residues split under one shortcut step. -/
theorem fixedPowerTwoObstruction (k : ℕ) (hk : 0 < k) :
    ∃ n m : ℕ, 0 < n ∧ 0 < m ∧ n ≡ m [MOD 2 ^ k] ∧
      ¬ shortcutCollatz n ≡ shortcutCollatz m [MOD 2 ^ k] := by
  cases k with
  | zero => omega
  | succ k =>
    let p : ℕ := 2 ^ k
    have hp : 0 < p := Nat.pow_pos (by decide)
    have hmodulus : (2 : ℕ) ^ (k + 1) = p * 2 := pow_succ 2 k
    refine ⟨p * 2, (p * 2) * 2, by omega, by omega, ?_, ?_⟩
    · change (p * 2) % 2 ^ (k + 1) = (p * 2 * 2) % 2 ^ (k + 1)
      rw [hmodulus, Nat.mod_self, Nat.mul_mod_right]
    · have halving (x : ℕ) : shortcutCollatz (x * 2) = x := by
        unfold shortcutCollatz
        have he : (x * 2) % 2 = 0 := by omega
        rw [if_pos he]
        omega
      change shortcutCollatz (p * 2) % 2 ^ (k + 1) ≠
        shortcutCollatz (p * 2 * 2) % 2 ^ (k + 1)
      rw [hmodulus, halving (p * 2), halving p, Nat.mod_self,
        Nat.mod_eq_of_lt (show p < p * 2 by omega)]
      omega

theorem noFixedPowerTwoFactor (k : ℕ) (hk : 0 < k) :
    ¬ ∃ G : ℕ → ℕ, Semiconj (fun n => n % 2 ^ k) shortcutCollatz G := by
  rintro ⟨G, h⟩
  obtain ⟨n, m, _, _, hnm, hsplit⟩ := fixedPowerTwoObstruction k hk
  apply hsplit
  calc
    shortcutCollatz n % 2 ^ k = G (n % 2 ^ k) := h n
    _ = G (m % 2 ^ k) := congrArg G hnm
    _ = shortcutCollatz m % 2 ^ k := (h m).symm

/-- UAC-088. A positive orbit reaches `target` if outside starts admit a
    strictly smaller positive iterate. -/
theorem reachesTargetOfStrictDescent (F : ℕ → ℕ) (target : Set ℕ)
    (stepPos : ∀ n : ℕ, 0 < n → 0 < F n)
    (descends : ∀ n : ℕ, 0 < n → n ∉ target → ∃ j : ℕ, 0 < j ∧ F^[j] n < n) :
    ∀ n : ℕ, 0 < n → ∃ t : ℕ, F^[t] n ∈ target := by
  apply TensorGeometryRoadmap.energy_descent_implies_entry F id target stepPos
  intro n hn ht
  obtain ⟨j, hj, hsmall⟩ := descends n hn ht
  exact ⟨j, hj, Or.inl hsmall⟩

theorem shortcutReachesOneOfStrictDescent
    (descends : ∀ n : ℕ, 1 < n → ∃ j : ℕ, 0 < j ∧ shortcutCollatz^[j] n < n) :
    ∀ n : ℕ, 0 < n → ∃ t : ℕ, shortcutCollatz^[t] n = 1 := by
  have h := reachesTargetOfStrictDescent shortcutCollatz ({1} : Set ℕ) shortcut_pos
    (fun n hn h1 => descends n (by simp only [Set.mem_singleton_iff] at h1; omega))
  simpa only [Set.mem_singleton_iff] using h

#print axioms finiteParityPrecision
#print axioms fixedPowerTwoObstruction
#print axioms noFixedPowerTwoFactor
#print axioms reachesTargetOfStrictDescent
#print axioms shortcutReachesOneOfStrictDescent

end UniverseAsComputation.SymbolicCollatz
