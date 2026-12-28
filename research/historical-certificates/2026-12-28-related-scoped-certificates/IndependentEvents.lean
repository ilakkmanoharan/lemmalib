import Std
namespace SRCM07
def leftOp {α β : Type} (f : α → α) (s : α × β) := (f s.1, s.2)
def rightOp {α β : Type} (g : β → β) (s : α × β) := (s.1, g s.2)
theorem independent_commute {α β : Type} (f : α → α) (g : β → β) (s : α × β) :
    leftOp f (rightOp g s) = rightOp g (leftOp f s) := rfl
#print axioms independent_commute
end SRCM07
