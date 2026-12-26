/-
Research source: Ilakkuvaselvi Manoharan
Independent Researcher, Naperville, Illinois, USA
ORCID: 0009-0008-8073-5416
Mathlib adaptation and replay audit prepared with OpenAI Codex.
-/
import Mathlib.Combinatorics.SimpleGraph.Trails
import SatTseitinGirth

set_option autoImplicit false
set_option relaxedAutoImplicit false

namespace SatWalkParityAudit

open SatTseitinCache SatTseitinGirth
open scoped Sym2

variable {V : Type} [DecidableEq V]

-- The catalogue allows stationary steps. They contribute two equal endpoint bits,
-- so omitting them preserves parity when forming a walk in the complete graph.
private def toWalk (start : V) : (rest : List V) →
    (⊤ : SimpleGraph V).Walk start (walkEnd start rest)
  | [] => .nil
  | next :: rest => if h : start = next then by
      subst next
      exact toWalk start rest
    else .cons ((SimpleGraph.top_adj start next).mpr h) (toWalk next rest)

private theorem walkParity_cons (start next : V) (rest : List V) (v : V) :
    parity (allBits (walkEdges start (next :: rest)) true) v =
      xor (hit (start, next) v) (parity (allBits (walkEdges next rest) true) v) := rfl

private theorem walkParity_eq_false_iff_even (start : V) (rest : List V) (v : V) :
    parity (allBits (walkEdges start rest) true) v = false ↔
      Even ((toWalk start rest).edges.countP fun e ↦ v ∈ e) := by
  induction rest generalizing start with
  | nil =>
    change false = false ↔ Even 0
    simp
  | cons next rest ih =>
    rw [walkParity_cons]
    by_cases h : start = next
    · subst next
      rw [toWalk, dite_eq_left rfl]
      change _ ↔ Even ((toWalk start rest).edges.countP fun e ↦ v ∈ e)
      simpa [hit] using ih start
    · rw [toWalk, dite_eq_right h]
      change _ ↔ Even ((s(start, next) :: (toWalk next rest).edges).countP fun e ↦ v ∈ e)
      rw [List.countP_cons]
      by_cases hs : start = v <;> by_cases hn : next = v
      · exact (h (hs.trans hn.symm)).elim
      all_goals
        simp [hit, hs, hn, Ne.symm, Nat.even_add_one, ← ih next]

private theorem hit_eq_false_iff (start finish v : V) :
    hit (start, finish) v = false ↔ start ≠ finish → v ≠ start ∧ v ≠ finish := by
  rcases eq_or_ne start finish with rfl | distinct
  · simp [hit]
  by_cases hs : start = v <;> by_cases hf : finish = v
  · exact (distinct (hs.trans hf.symm)).elim
  all_goals
    simp [hit, distinct, hs, hf, Ne.symm]

/-- The patched library lemma recovers `SatTseitinGirth.walk_boundary` verbatim. -/
theorem walk_boundary_from_mathlib (start : V) (rest : List V) (v : V) :
    parity (allBits (walkEdges start rest) true) v = hit (start, walkEnd start rest) v := by
  have h := (walkParity_eq_false_iff_even start rest v).trans <|
    ((toWalk start rest).even_countP_edges_iff v).trans (hit_eq_false_iff _ _ _).symm
  cases hLeft : parity (allBits (walkEdges start rest) true) v <;>
    cases hRight : hit (start, walkEnd start rest) v <;> simp_all

/-- The closed-walk corollary also retains the original catalogue statement. -/
theorem closed_walk_even_from_mathlib (start : V) (rest : List V)
    (closed : walkEnd start rest = start) : EvenSupport (walkEdges start rest) := by
  intro v
  rw [walk_boundary_from_mathlib, closed]
  simp [hit]

#print axioms SimpleGraph.Walk.even_countP_edges_iff
#print axioms SatTseitinGirth.walk_boundary
#print axioms SatTseitinGirth.closed_walk_even
#print axioms walk_boundary_from_mathlib
#print axioms closed_walk_even_from_mathlib

end SatWalkParityAudit
