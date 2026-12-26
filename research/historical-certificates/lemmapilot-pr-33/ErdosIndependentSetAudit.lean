import Mathlib.Combinatorics.SimpleGraph.Clique

set_option autoImplicit false

namespace SimpleGraph

/-- Every infinite vertex set in a graph with finite neighborhoods contains an
infinite independent subset. -/
theorem exists_infinite_isIndepSet_subset_of_finite_neighborSet
    {V : Type*} (G : SimpleGraph V) {s : Set V} (hs : s.Infinite)
    (hfinite : ∀ v, (G.neighborSet v).Finite) :
    ∃ t ⊆ s, t.Infinite ∧ G.IsIndepSet t := by
  classical
  have fresh (history : Finset V) : ∃ v ∈ s,
      ∀ u ∈ history, u ≠ v ∧ ¬ G.Adj u v := by
    let excluded : Set V := (history : Set V) ∪ ⋃ u : history, G.neighborSet u
    have hexcluded : excluded.Finite :=
      history.finite_toSet.union (Set.finite_iUnion fun u : history => hfinite u)
    obtain ⟨v, hvs, hv⟩ := (hs.sdiff hexcluded).nonempty
    refine ⟨v, hvs, fun u hu => ⟨?_, ?_⟩⟩
    · rintro rfl
      exact hv (Or.inl hu)
    · intro hadj
      exact hv (Or.inr (Set.mem_iUnion.mpr ⟨⟨u, hu⟩, hadj⟩))
  let next (history : Finset V) : V := Classical.choose (fresh history)
  let history : ℕ → Finset V := Nat.rec ∅ fun _ past => insert (next past) past
  let f (n : ℕ) : V := next (history n)
  have mem_history (i j : ℕ) (h : i < j) : f i ∈ history j := by
    induction j with
    | zero => exact (Nat.not_lt_zero _ h).elim
    | succ j ih =>
      change f i ∈ insert (f j) (history j)
      rcases Nat.lt_succ_iff_lt_or_eq.mp h with hij | rfl
      · exact Finset.mem_insert_of_mem (ih hij)
      · exact Finset.mem_insert_self _ _
  have separate (i j : ℕ) (h : i < j) : f i ≠ f j ∧ ¬ G.Adj (f i) (f j) :=
    (Classical.choose_spec (fresh (history j))).2 (f i) (mem_history i j h)
  have hInjective : Function.Injective f := by
    intro i j h
    by_contra hne
    rcases lt_or_gt_of_ne hne with hij | hji
    · exact (separate i j hij).1 h
    · exact (separate j i hji).1 h.symm
  refine ⟨Set.range f, ?_, Set.infinite_range_of_injective hInjective, G.isIndepSet_iff.mpr ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (Classical.choose_spec (fresh (history n))).1
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne hadj
    rcases lt_or_gt_of_ne (show i ≠ j from fun hij => hne (congrArg f hij)) with hij | hji
    · exact (separate i j hij).2 hadj
    · exact (separate j i hji).2 hadj.symm

#print axioms exists_infinite_isIndepSet_subset_of_finite_neighborSet

end SimpleGraph
