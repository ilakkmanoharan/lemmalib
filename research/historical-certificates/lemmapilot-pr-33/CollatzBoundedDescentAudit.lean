import Mathlib.Order.Nat

set_option autoImplicit false

namespace Nat

/-- If each index before the final window admits a bounded forward step that
does not increase the value, some index in the final window has value at most
the value at the starting index. -/
theorem exists_le_in_final_window_of_bounded_descent
    {α : Type*} [Preorder α] (f : ℕ → α) {i n h : ℕ} (hi : i ≤ n)
    (step : ∀ j, i ≤ j → j + h ≤ n → ∃ k, j < k ∧ k ≤ j + h ∧ f k ≤ f j) :
    ∃ j, i ≤ j ∧ j ≤ n ∧ n < j + h ∧ f j ≤ f i := by
  classical
  let eligible (k : ℕ) := i ≤ k ∧ f k ≤ f i
  let j := findGreatest eligible n
  have hj : eligible j := findGreatest_spec hi (show eligible i from ⟨le_rfl, le_rfl⟩)
  by_cases hfinal : n < j + h
  · exact ⟨j, hj.1, findGreatest_le n, hfinal, hj.2⟩
  · have hbefore : j + h ≤ n := Nat.le_of_not_gt hfinal
    obtain ⟨k, hjk, hk, hkf⟩ := step j hj.1 hbefore
    have hke : eligible k := ⟨hj.1.trans hjk.le, hkf.trans hj.2⟩
    exact (findGreatest_is_greatest hjk (hk.trans hbefore) hke).elim

end Nat

-- The exact strict form of the finite trace lemma from Left to Solve #278106.
theorem last_window_of_bounded_descent_replay {α : Type*} [Preorder α]
    (f : ℕ → α) (n h : ℕ)
    (step : ∀ j, j + h ≤ n → ∃ k, j < k ∧ k ≤ j + h ∧ f k < f j) :
    ∃ j, j ≤ n ∧ n < j + h ∧ f j ≤ f 0 := by
  obtain ⟨j, _, hj, hfinal, hvalue⟩ :=
    Nat.exists_le_in_final_window_of_bounded_descent f (Nat.zero_le n) (h := h) fun j _ hbefore => by
      obtain ⟨k, hjk, hk, hlt⟩ := step j hbefore
      exact ⟨k, hjk, hk, hlt.le⟩
  exact ⟨j, hj, hfinal, hvalue⟩

#print axioms Nat.exists_le_in_final_window_of_bounded_descent
#print axioms last_window_of_bounded_descent_replay
