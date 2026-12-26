import OMAReductions.R_CollatzConjecture_collatz_conjecture_R3
import AsynchronousPair

/-!
Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA.
ORCID: 0009-0008-8073-5416. OpenAI Codex assisted with formalization.
-/

namespace CollatzCoalescence

open CollatzConjecture Classical

/-- The anchors may come from a sparse set. The other coordinate includes
every natural below the cutoff, including zero. -/
def SparseAnchorPairEstimate (pool : ℕ → Finset ℕ) : Prop :=
  (∀ X, ∀ a ∈ pool X, 0 < a) ∧
    ∀ d N : ℕ, 0 < d → ∃ X T : ℕ, N ≤ X ∧
      d * pairMisses collatzStep (pool X) X T < (pool X).card * X

private lemma step_pos {a : ℕ} (ha : 0 < a) : 0 < collatzStep a := by
  unfold collatzStep
  split
  · rename_i heven
    rw [Nat.even_iff] at heven
    omega
  · omega

private lemma iterate_pos (T : ℕ) {a : ℕ} (ha : 0 < a) :
    0 < collatzStep^[T] a := by
  induction T with
  | zero => exact ha
  | succ T ih =>
      rw [Function.iterate_succ_apply']
      exact step_pos ih

/-- Bounded asynchronous meetings with a pool of positive anchors imply
the exact common-target hypothesis registered at Left to Solve. -/
theorem registered_near_universal_from_sparse_anchor_pairs {pool : ℕ → Finset ℕ}
    (h : SparseAnchorPairEstimate pool) :
    OMA.R_CollatzConjecture_collatz_conjecture_R3.H1 := by
  intro d N hd
  obtain ⟨X, T, hNX, hpairs⟩ := h.2 d N hd
  obtain ⟨a, ha, hbound⟩ := bounded_common_target_of_pair_misses hpairs
  refine ⟨X, collatzStep^[T] a, hNX, iterate_pos T (h.1 X a ha), ?_⟩
  refine lt_of_le_of_lt (Nat.mul_le_mul_left d (Finset.card_le_card ?_)) hbound
  intro b hb
  obtain ⟨hbX, hmiss⟩ := Finset.mem_filter.mp hb
  exact Finset.mem_filter.mpr ⟨hbX, fun ⟨t, _, ht⟩ => hmiss ⟨t, ht⟩⟩

/-- Attach the existing predecessor-density condition to reach the original
quantified Collatz statement. -/
theorem collatz_of_sparse_anchor_pairs {pool : ℕ → Finset ℕ}
    (h : SparseAnchorPairEstimate pool)
    (density : OMA.R_CollatzConjecture_collatz_conjecture_R3.H2) :
    type_of% @CollatzConjecture.collatz_conjecture :=
  OMA.R_CollatzConjecture_collatz_conjecture_R3.main
    (registered_near_universal_from_sparse_anchor_pairs h) density

end CollatzCoalescence

#print axioms CollatzCoalescence.registered_near_universal_from_sparse_anchor_pairs
#print axioms CollatzCoalescence.collatz_of_sparse_anchor_pairs
