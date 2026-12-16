import Init

/-!
# Envelope · SequenceEnvelope

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzWindowArithmetic

theorem sequence_envelope (M j : Nat) (y o : Nat → Nat)
    (h0 : o 0 = 0)
    (hstep : ∀ i < j,
      (o (i + 1) = o i ∧ 2 * y (i + 1) = y i) ∨
      (o (i + 1) = o i + 1 ∧ (2 * M) * y (i + 1) ≤ y i * (3 * M + 1))) :
    y j * (2 ^ j * M ^ o j) ≤ y 0 * (3 * M + 1) ^ o j := by
  induction j with
  | zero => simp [h0]
  | succ j ih =>
    have hprev := ih (fun i hi => hstep i (Nat.lt_trans hi (Nat.lt_succ_self j)))
    rcases hstep j (Nat.lt_succ_self j) with ⟨ho, he⟩ | ⟨ho, hw⟩
    · calc
        _ = (2 * y (j + 1)) * (2 ^ j * M ^ o j) := by
          rw [ho, Nat.pow_succ]; ac_rfl
        _ = y j * (2 ^ j * M ^ o j) := by rw [he]
        _ ≤ y 0 * (3 * M + 1) ^ o j := hprev
        _ = _ := by rw [ho]
    · calc
        _ = ((2 * M) * y (j + 1)) * (2 ^ j * M ^ o j) := by
          simp only [ho, Nat.pow_succ]
          ac_rfl
        _ ≤ (y j * (3 * M + 1)) * (2 ^ j * M ^ o j) := Nat.mul_le_mul_right _ hw
        _ = (3 * M + 1) * (y j * (2 ^ j * M ^ o j)) := by ac_rfl
        _ ≤ (3 * M + 1) * (y 0 * (3 * M + 1) ^ o j) := Nat.mul_le_mul_left _ hprev
        _ = _ := by rw [ho, Nat.pow_succ]; ac_rfl

end CollatzWindowArithmetic
