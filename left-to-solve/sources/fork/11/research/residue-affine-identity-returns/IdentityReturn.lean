import Lean
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
Ilakkuvaselvi Manoharan
Independent Researcher, Naperville, Illinois, USA
ORCID 0009-0008-8073-5416

This file formalizes the arithmetic progression in the identity-return case
of the periodic-word test. OpenAI Codex assisted with the Lean formalization.
-/

namespace ResidueAffineReturns

/-- The cleared prefix congruences of a length-k residue word. -/
def Admissible (m : ℤ) (k : ℕ) (A B r : ℕ → ℤ) (n : ℤ) : Prop :=
  ∀ j < k, m ^ (j + 1) ∣ A j * n + B j - m ^ j * r j

/-- The cleared prefix congruences and the final affine return equation. -/
def ReturnsOnWord (m : ℤ) (k : ℕ) (A B r : ℕ → ℤ) (n : ℤ) : Prop :=
  Admissible m k A B r n ∧ (m ^ k - A k) * n = B k

theorem admissible_lift {m n : ℤ} {k : ℕ} {A B r : ℕ → ℤ}
    (hn : Admissible m k A B r n) (t : ℤ) :
    Admissible m k A B r (n + t * m ^ k) := by
  intro j hj
  obtain ⟨q, hq⟩ := hn j hj
  have hfactor : k = j + 1 + (k - (j + 1)) := by omega
  have hpow : m ^ k = m ^ (j + 1) * m ^ (k - (j + 1)) :=
    (congrArg (fun d : ℕ => m ^ d) hfactor).trans (pow_add m _ _)
  refine ⟨q + A j * t * m ^ (k - (j + 1)), ?_⟩
  calc
    _ = (A j * n + B j - m ^ j * r j) + A j * t * m ^ k := by ring
    _ = _ := by rw [hq, hpow]; ring

theorem identity_return_progression {m n : ℤ} {k : ℕ} {A B r : ℕ → ℤ}
    (hm : 0 < m) (hn : 0 < n) (hrealizes : Admissible m k A B r n)
    (hA : A k = m ^ k) (hB : B k = 0) :
    StrictMono (fun t : ℕ => n + (t : ℤ) * m ^ k) ∧
      ∀ t : ℕ, 0 < n + (t : ℤ) * m ^ k ∧
        ReturnsOnWord m k A B r (n + (t : ℤ) * m ^ k) := by
  have hpowPos : 0 < m ^ k := pow_pos hm k
  constructor
  · intro s t hst
    have hcasts : (s : ℤ) < (t : ℤ) := by exact_mod_cast hst
    change n + (s : ℤ) * m ^ k < n + (t : ℤ) * m ^ k
    simpa only [add_comm n] using add_lt_add_left (mul_lt_mul_of_pos_right hcasts hpowPos) n
  · intro t
    have hcast : (0 : ℤ) ≤ t := by positivity
    refine ⟨add_pos_of_pos_of_nonneg hn (mul_nonneg hcast hpowPos.le),
      admissible_lift hrealizes t, ?_⟩
    simp [hA, hB]

end ResidueAffineReturns

#print axioms ResidueAffineReturns.admissible_lift
#print axioms ResidueAffineReturns.identity_return_progression
