import Std
namespace SRCMCausal
-- 15: marginal conservation under a local stochastic kernel encoded by mass splits.
-- Each original joint mass m_ij is distributed over two new local outcomes.
theorem local_marginal_conserved (m0 m1 a0 a1 b0 b1 : Nat)
    (h0 : a0+a1=m0) (h1 : b0+b1=m1) :
    (a0+b0)+(a1+b1)=m0+m1 := by omega

-- A scheduler may reorder pairwise commuting transformations in a legal adjacent swap.
theorem commute_in_context {S : Type} (u v before after : S → S)
    (commutes : ∀ s, u (v s) = v (u s)) (s : S) :
    after (u (v (before s))) = after (v (u (before s))) := by rw [commutes]

-- Counterexample: two individually valid maps on a shared bit need not commute.
theorem overlapping_operations_not_commuting :
    (fun (_ : Bool) => false) (!true) ≠ !( (fun (_ : Bool) => false) true) := by decide


end SRCMCausal

#print axioms SRCMCausal.local_marginal_conserved
#print axioms SRCMCausal.commute_in_context
#print axioms SRCMCausal.overlapping_operations_not_commuting
