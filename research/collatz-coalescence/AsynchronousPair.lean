import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Nat.Basic
import Mathlib.Logic.Function.Iterate
import Lean.Elab.Tactic.Omega

/-!
# Bounded asynchronous orbit meetings

Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA.
ORCID: 0009-0008-8073-5416. OpenAI Codex assisted with formalization.
-/

namespace CollatzCoalescence

open scoped BigOperators

/-- The two bounded orbit segments have a common value, with separate clocks. -/
def MeetsBy (f : ℕ → ℕ) (T a b : ℕ) : Prop :=
  ∃ i : Fin (T + 1), ∃ j : Fin (T + 1), f^[i.val] a = f^[j.val] b

/-- The number of starts below `X` whose orbit has no bounded meeting with
the specified anchor. -/
noncomputable def missedBy (f : ℕ → ℕ) (X T a : ℕ) : ℕ := by
  classical
  exact ((Finset.range X).filter (fun b => ¬ MeetsBy f T a b)).card

/-- Count ordered nonmeeting pairs in a rectangle of anchors and starts. -/
noncomputable def pairMisses (f : ℕ → ℕ) (anchors : Finset ℕ) (X T : ℕ) : ℕ :=
  ∑ a ∈ anchors, missedBy f X T a

theorem reaches_anchor_endpoint {f : ℕ → ℕ} {T a b : ℕ}
    (h : MeetsBy f T a b) :
    ∃ t ≤ 2 * T, f^[t] b = f^[T] a := by
  obtain ⟨i, j, hmeet⟩ := h
  have hi : i.val ≤ T := Nat.le_of_lt_succ i.isLt
  have hj : j.val ≤ T := Nat.le_of_lt_succ j.isLt
  refine ⟨T - i.val + j.val, by omega, ?_⟩
  rw [Function.iterate_add_apply, ← hmeet, ← Function.iterate_add_apply,
    Nat.sub_add_cancel hi]

theorem exists_anchor_with_few_misses {f : ℕ → ℕ} {anchors : Finset ℕ}
    {X T d : ℕ} (hpair : d * pairMisses f anchors X T < anchors.card * X) :
    ∃ a ∈ anchors, d * missedBy f X T a < X := by
  classical
  by_contra h
  have hrow : ∀ a ∈ anchors, X ≤ d * missedBy f X T a := by
    intro a ha
    exact Nat.le_of_not_gt (fun hlt => h ⟨a, ha, hlt⟩)
  have hbound : anchors.card * X ≤ d * pairMisses f anchors X T := calc
    anchors.card * X = ∑ _a ∈ anchors, X := by simp
    _ ≤ ∑ a ∈ anchors, d * missedBy f X T a := Finset.sum_le_sum hrow
    _ = d * pairMisses f anchors X T := by rw [pairMisses, Finset.mul_sum]
  exact (Nat.not_lt_of_ge hbound) hpair

/-- A high bounded meeting rate on any anchor pool yields a common endpoint.
The reference starts all lie in the ordinary initial interval `range X`. -/
theorem bounded_common_target_of_pair_misses {f : ℕ → ℕ} {anchors : Finset ℕ}
    {X T d : ℕ} (hpair : d * pairMisses f anchors X T < anchors.card * X) :
    ∃ a ∈ anchors, d * ((Finset.range X).filter
      (fun b => ¬ ∃ t ≤ 2 * T, f^[t] b = f^[T] a)).card < X := by
  classical
  obtain ⟨a, ha, hmiss⟩ := exists_anchor_with_few_misses hpair
  refine ⟨a, ha, lt_of_le_of_lt (Nat.mul_le_mul_left d ?_) hmiss⟩
  apply Finset.card_le_card
  intro b hb
  obtain ⟨hbX, hmissEndpoint⟩ := Finset.mem_filter.mp hb
  exact Finset.mem_filter.mpr ⟨hbX, fun hmeet =>
    hmissEndpoint (reaches_anchor_endpoint hmeet)⟩

end CollatzCoalescence

#print axioms CollatzCoalescence.reaches_anchor_endpoint
#print axioms CollatzCoalescence.exists_anchor_with_few_misses
#print axioms CollatzCoalescence.bounded_common_target_of_pair_misses
