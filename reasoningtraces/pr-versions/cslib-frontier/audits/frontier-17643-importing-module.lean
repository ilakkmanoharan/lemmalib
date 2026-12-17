module

import CslibFrontier.Logics.Propositional.CNF.SelectorCache
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Fintype.Pi

namespace Cslib.Logic.PL.CNF.SelectorCache

open SelectorResidual (OccurrenceRenames Renames State Vertex residual)

private theorem flatSound {n : Nat} {f g : CNF (Vertex n)}
    (h : f.flatten = g.flatten) : OccurrenceRenames f g := by
  refine ⟨id, Function.injective_id, ?_⟩
  have mapId : (fun l : Literal (Vertex n) => (id l.1, l.2)) = id := by
    funext l
    cases l
    rfl
  simpa only [mapId, List.map_id, h] using List.Perm.refl g.flatten

private def flatKey {n : Nat} (f : CNF (Vertex n)) : List (Literal (Vertex n)) :=
  f.flatten

private def twoSelectorFlatKeys : Finset (List (Literal (Vertex 2))) :=
  (Finset.univ : Finset (State 2)).image (fun s => flatKey (residual s))

private theorem mem_twoSelectorFlatKeys (s : State 2) :
    flatKey (residual s) ∈ twoSelectorFlatKeys := by
  unfold twoSelectorFlatKeys
  exact Finset.mem_image.mpr ⟨s, Finset.mem_univ s, rfl⟩

private theorem twoSelectorFlatClosed : Closed (n := 2) flatKey twoSelectorFlatKeys where
  root_mem := mem_twoSelectorFlatKeys (fun _ => none)
  children_mem := by
    intro s _ unfinished
    obtain ⟨i, missing⟩ := unfinished
    exact ⟨i, missing, fun b => mem_twoSelectorFlatKeys (Function.update s i (some b))⟩

private theorem twoSelectorFlatAudit : 4 ≤ twoSelectorFlatKeys.card :=
  card_ge_two_pow (n := 2) (key := flatKey) (fun _ _ h => flatSound h) twoSelectorFlatClosed

private def twoSelectorClauseKeys : Finset (CNF (Vertex 2)) :=
  (Finset.univ : Finset (State 2)).image (@residual 2)

private theorem mem_twoSelectorClauseKeys (s : State 2) :
    residual s ∈ twoSelectorClauseKeys := by
  unfold twoSelectorClauseKeys
  exact Finset.mem_image.mpr ⟨s, Finset.mem_univ s, rfl⟩

private theorem identitySound (f g : CNF (Vertex 2)) (h : id f = id g) : Renames f g := by
  change f = g at h
  subst g
  refine ⟨id, Function.injective_id, f, ?_, ?_⟩
  · simpa only [CNF.relabel_id] using List.Perm.refl f
  · induction f with
    | nil => exact .nil
    | cons c _ ih => exact .cons (List.Perm.refl c) ih

private theorem twoSelectorClauseClosed : Closed (n := 2) id twoSelectorClauseKeys where
  root_mem := mem_twoSelectorClauseKeys (fun _ => none)
  children_mem := by
    intro s _ unfinished
    obtain ⟨i, missing⟩ := unfinished
    exact ⟨i, missing, fun b => mem_twoSelectorClauseKeys (Function.update s i (some b))⟩

private theorem twoSelectorClauseAudit : 4 ≤ twoSelectorClauseKeys.card :=
  card_ge_two_pow (n := 2) (key := id)
    (fun _ _ h => (identitySound _ _ h).occurrenceRenames) twoSelectorClauseClosed

private def zeroKey (_ : CNF (Vertex 0)) : Unit := ()

private theorem zeroClosed : Closed zeroKey ({()} : Finset Unit) where
  root_mem := by simp [zeroKey]
  children_mem := by
    rintro _ _ ⟨i, _⟩
    exact Fin.elim0 i

private theorem zeroSound (a b : Fin 0 → Bool) :
    OccurrenceRenames (residual (fun i => some (a i))) (residual (fun i => some (b i))) := by
  have same : a = b := by
    funext i
    exact Fin.elim0 i
  subst b
  exact flatSound rfl

private theorem zeroAudit : 2 ^ 0 ≤ ({()} : Finset Unit).card :=
  card_ge_two_pow (n := 0) (key := zeroKey) (fun a b _ => zeroSound a b) zeroClosed

#print axioms SelectorResidual.Renames.occurrenceRenames
#print axioms SelectorResidual.OccurrenceRenames.exists_count_eq
#print axioms SelectorResidual.Renames.exists_count_eq
#print axioms SelectorResidual.eq_of_occurrenceRenames
#print axioms SelectorResidual.eq_of_renames
#print axioms card_ge_two_pow
#print axioms twoSelectorFlatAudit
#print axioms twoSelectorClauseAudit
#print axioms zeroAudit

end Cslib.Logic.PL.CNF.SelectorCache
