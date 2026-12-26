import TauCeti.Logic.Propositional.RestrictionBoundary

open TauCeti.Propositional

private def F : CNF (Fin 4) := {{(0, true), (1, true)}, {(2, true), (3, true)}}
private def U : Finset (Fin 4) := {0, 2, 3}
private def a (v : Fin 4) : Bool := decide (v = 2)
private def b (v : Fin 4) : Bool := decide (v = 3)
private def flipBoundary (v : Fin 4) : Bool := decide (v = 0 ∨ v = 2)

example : F.restrict (U.image fun v ↦ (v, a v)) = {{(1, true)}} := by decide
example : F.restrict (U.image fun v ↦ (v, b v)) = {{(1, true)}} := by decide
example : F.restrict (U.image fun v ↦ (v, false)) = {{(1, true)}, ∅} := by decide
example : F.restrict (U.image fun v ↦ (v, flipBoundary v)) = ∅ := by decide

#print axioms CNF.restrict_eq_of_agree_on_boundary
