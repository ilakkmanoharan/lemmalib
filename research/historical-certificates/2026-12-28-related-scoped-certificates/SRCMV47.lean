import Std
namespace SRCMV
-- 47: finite local probability/no-signaling and causal composition.
theorem marginal_equal (a b c d u v : Int)
    (h1 : a+b=u) (h2 : c+d=v) :
    (a+c)+(b+d)=u+v := by omega
theorem local_trace_preservation (a b p q den : Int)
    (h : p+q=den) :
    (p*a+q*b)+(q*a+p*b)=den*(a+b) := by
  calc
    _ = (p+q)*(a+b) := by simp [Int.add_mul, Int.mul_add]; omega
    _ = _ := by rw [h]
theorem disjoint_actions_commute {A B : Type} (f : A → A) (g : B → B)
    (s : A × B) :
    (f s.1,g s.2)=(fun p : A × B => (p.1,g p.2)) (f s.1,s.2) := rfl

end SRCMV
#print axioms SRCMV.marginal_equal
#print axioms SRCMV.local_trace_preservation
#print axioms SRCMV.disjoint_actions_commute
