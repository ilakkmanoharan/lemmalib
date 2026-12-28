import Std
namespace SRCMIV
-- 33: exact bidirectional conjugacy and selective order-independence.
theorem transported_equivariance {S T : Type} (g : S → T) (inv : T → S)
    (left : ∀ s, inv (g s)=s) (a : S → S) (s : S) :
    g (a s) = (fun t => g (a (inv t))) (g s) := by simp [left]
theorem independent_local_operations {A B : Type} (f : A → A) (g : B → B)
    (x : A × B) :
    (fun p : A × B => (f p.1,p.2)) ((fun p : A × B => (p.1,g p.2)) x)
    = (fun p : A × B => (p.1,g p.2)) ((fun p : A × B => (f p.1,p.2)) x) := rfl
theorem invertible_transport_preserves_commutation {S T : Type}
    (g : S → T) (inv : T → S) (left : ∀ s, inv (g s)=s)
    (a b : S → S) (h : ∀ s, a (b s)=b (a s)) (t : T) :
    (fun t => g (a (inv t))) ((fun t => g (b (inv t))) t)
      = (fun t => g (b (inv t))) ((fun t => g (a (inv t))) t) := by
  simp [left,h]

-- 34: two-state energy/population constraints and conserved joint energy.
def energy (e f p q : Int) := e*p+f*q
theorem energy_balance_shift (e f p q t : Int) :
    energy e f (p-t) (q+t)-energy e f p q=(f-e)*t := by
  simp [energy,Int.mul_sub,Int.mul_add,Int.sub_mul]; omega
theorem equal_shell_preservation (e p q t : Int) :
    energy e e (p-t) (q+t)=energy e e p q := by
  have h := energy_balance_shift e e p q t; simp at h; omega
theorem transfer_requires_budget (system apparatus residual : Int)
    (h : system+apparatus+residual=0) : apparatus=-system-residual := by omega
theorem degenerate_record_equal_energy (e : Int) (p q : Nat) :
    energy e e (Int.ofNat p) (Int.ofNat q) = e*(Int.ofNat p+Int.ofNat q) := by
  simp [energy,Int.mul_add]


-- 37: a copied committed bit has consistent records; erase does not imply identity.
theorem repeated_read {V : Type} (v : V) : (v,v).1=(v,v).2 := rfl
theorem overlap_consistency {I V : Type} (r s : I → Option V)
    (g : I → V) (hr : ∀ i x, r i=some x → g i=x)
    (hs : ∀ i y, s i=some y → g i=y)
    (i : I) (x y : V) (hx : r i=some x) (hy : s i=some y) : x=y := by
  exact (hr i x hx).symm.trans (hs i y hy)
theorem erase_many_to_one : ∃ a b : Bool, a≠b ∧ (fun _ : Bool => false) a=(fun _ : Bool => false) b :=
  ⟨true,false,by decide,rfl⟩


end SRCMIV

#print axioms SRCMIV.transported_equivariance
#print axioms SRCMIV.independent_local_operations
#print axioms SRCMIV.invertible_transport_preserves_commutation
#print axioms SRCMIV.energy_balance_shift
#print axioms SRCMIV.equal_shell_preservation
#print axioms SRCMIV.transfer_requires_budget
#print axioms SRCMIV.degenerate_record_equal_energy
#print axioms SRCMIV.repeated_read
#print axioms SRCMIV.overlap_consistency
#print axioms SRCMIV.erase_many_to_one
