import Lean

/-! Sharp three-expansion descent for the ternary seven-cycle map.
Research by Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416).
Lean drafting assisted by OpenAI ChatGPT/Codex. -/

namespace TensorGeometryRoadmap

def ternaryStep (n : Nat) : Nat :=
  if n % 3 = 0 then n / 3 else if n % 3 = 1 then 4 * (n / 3) + 4 else 4 * (n / 3) + 3

theorem ternary_step_upper (n : Nat) : 3 * ternaryStep n ≤ 4 * n + 8 := by
  unfold ternaryStep
  split
  · omega
  · split <;> omega

theorem ternary_three_expansion_bound (n : Nat) (hn : 18 ≤ n) :
    64 * n + 296 < 81 * n := by omega

def ternaryEEED (n : Nat) : Prop :=
  n % 3 ≠ 0 ∧ ternaryStep n % 3 ≠ 0 ∧ ternaryStep (ternaryStep n) % 3 ≠ 0 ∧
    ternaryStep (ternaryStep (ternaryStep n)) % 3 = 0

instance (n : Nat) : Decidable (ternaryEEED n) := by
  unfold ternaryEEED
  infer_instance

def endpoint (n : Nat) : Nat := ternaryStep (ternaryStep (ternaryStep (ternaryStep n)))

private def SharpBelow : Nat → Prop
  | 0 => True
  | k + 1 => (ternaryEEED k → (endpoint k < k ↔ k ≠ 4)) ∧ SharpBelow k

private instance (k : Nat) : Decidable (SharpBelow k) := by
  induction k with
  | zero => exact isTrue True.intro
  | succ k ih =>
    letI : Decidable (SharpBelow k) := ih
    change Decidable ((ternaryEEED k → (endpoint k < k ↔ k ≠ 4)) ∧ SharpBelow k)
    infer_instance

private theorem sharp_below (k : Nat) (hc : SharpBelow k) (n : Nat) (hn : n < k)
    (hw : ternaryEEED n) : endpoint n < n ↔ n ≠ 4 := by
  induction k with
  | zero => omega
  | succ k ih =>
    change (ternaryEEED k → (endpoint k < k ↔ k ≠ 4)) ∧ SharpBelow k at hc
    by_cases he : n = k
    · subst n
      exact hc.1 hw
    · exact ih hc.2 (by omega)

theorem ternary_eeed_descends_iff (n : Nat) (hw : ternaryEEED n) :
    endpoint n < n ↔ n ≠ 4 := by
  by_cases hn : 18 ≤ n
  · constructor
    · omega
    · intro _
      have h₁ := ternary_step_upper n
      have h₂ := ternary_step_upper (ternaryStep n)
      have h₃ := ternary_step_upper (ternaryStep (ternaryStep n))
      have hD : endpoint n = ternaryStep (ternaryStep (ternaryStep n)) / 3 :=
        if_pos hw.2.2.2
      rw [hD]
      omega
  · exact sharp_below 18 (by decide) n (by omega) hw

theorem ternary_eeed_exception : ternaryEEED 4 ∧ endpoint 4 = 5 := by decide

end TensorGeometryRoadmap

#print axioms TensorGeometryRoadmap.ternary_step_upper
#print axioms TensorGeometryRoadmap.ternary_three_expansion_bound
#print axioms TensorGeometryRoadmap.ternary_eeed_descends_iff
#print axioms TensorGeometryRoadmap.ternary_eeed_exception
