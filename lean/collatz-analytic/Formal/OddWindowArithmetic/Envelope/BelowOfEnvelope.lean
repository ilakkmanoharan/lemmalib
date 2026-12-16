import Init
import Formal.OddWindowArithmetic.Envelope.SequenceEnvelope

/-!
# Envelope · BelowOfEnvelope

Collatz research modules extracted from `Formal.OddWindowArithmetic`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option autoImplicit false
set_option maxRecDepth 8192
set_option exponentiation.threshold 1200

namespace CollatzWindowArithmetic

theorem below_of_envelope {M p q k : Nat} {y o : Nat → Nat}
    (h0 : o 0 = 0)
    (hstep : ∀ i < q * k, M ≤ y i →
      (o (i + 1) = o i ∧ 2 * y (i + 1) = y i) ∨
      (o (i + 1) = o i + 1 ∧ (2 * M) * y (i + 1) ≤ y i * (3 * M + 1)))
    (hfactor : 2 * (3 * M + 1) ^ p ≤ 2 ^ q * M ^ p)
    (hsize : y 0 < M * 2 ^ k)
    (hodd : o (q * k) ≤ p * k) :
    ∃ j ≤ q * k, y j < M := by
  apply Classical.byContradiction
  intro h
  have hlarge : ∀ i ≤ q * k, M ≤ y i := by
    intro i hi
    exact Nat.le_of_not_gt (fun hm => h ⟨i, hi, hm⟩)
  let d := p * k - o (q * k)
  let C := 3 * M + 1
  have hsum : o (q * k) + d = p * k := by dsimp [d]; omega
  have hMC : M ≤ C := by dsimp [C]; omega
  have hbound : y (q * k) * (2 ^ (q * k) * M ^ o (q * k)) ≤ y 0 * C ^ o (q * k) :=
    sequence_envelope M (q * k) y o h0 (fun i hi => hstep i hi (hlarge i (Nat.le_of_lt hi)))
  have hpowM : M ^ d ≤ C ^ d := Nat.pow_le_pow_left hMC d
  have hfactorK := Nat.pow_le_pow_left hfactor k
  have hfactor' : 2 ^ k * C ^ (p * k) ≤ 2 ^ (q * k) * M ^ (p * k) := by
    simpa only [Nat.mul_pow, ← Nat.pow_mul] using hfactorK
  have hscaled : (2 ^ k * y (q * k)) * C ^ (p * k) ≤ y 0 * C ^ (p * k) := by
    calc
      _ = y (q * k) * (2 ^ k * C ^ (p * k)) := by ac_rfl
      _ ≤ y (q * k) * (2 ^ (q * k) * M ^ (p * k)) := Nat.mul_le_mul_left _ hfactor'
      _ = (y (q * k) * (2 ^ (q * k) * M ^ o (q * k))) * M ^ d := by
        rw [← hsum, Nat.pow_add]; ac_rfl
      _ ≤ (y 0 * C ^ o (q * k)) * M ^ d := Nat.mul_le_mul_right _ hbound
      _ ≤ (y 0 * C ^ o (q * k)) * C ^ d := Nat.mul_le_mul_left _ hpowM
      _ = _ := by rw [← hsum, Nat.pow_add]; ac_rfl
  have hCpos : 0 < C ^ (p * k) := Nat.pow_pos (by dsimp [C]; omega)
  have hy : 2 ^ k * y (q * k) ≤ y 0 := Nat.le_of_mul_le_mul_right hscaled hCpos
  have hMy : M ≤ y (q * k) := hlarge (q * k) (Nat.le_refl _)
  have hlo : M * 2 ^ k ≤ y 0 := by
    rw [Nat.mul_comm M (2 ^ k)]
    exact Nat.le_trans (Nat.mul_le_mul_left (2 ^ k) hMy) hy
  exact (Nat.not_lt_of_ge hlo) hsize

end CollatzWindowArithmetic
