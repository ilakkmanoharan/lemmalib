import Mathlib.Tactic.Ring

/-!
Ilakkuvaselvi Manoharan
Independent Researcher, Naperville, Illinois, USA
ORCID 0009-0008-8073-5416

Extracted from the published ResidueDescent.lean in The Backward Collatz Fractal
and the Problem of Descent. The three plateau statements and proofs retain
the published text. OpenAI Codex assisted with formalization and preparation
of this evidence packet.
-/

namespace ResidueDescent

def shortcut (n : ℕ) := if n % 2 = 0 then n / 2 else (3*n+1)/2
def multiplier (n : ℕ) := if n % 2 = 0 then 1 else 3

def value : ℕ → ℕ → ℕ
  | 0, n => n
  | k+1, n => shortcut (value k n)

def coefficient : ℕ → ℕ → ℕ
  | 0, _ => 1
  | k+1, n => multiplier (value k n) * coefficient k n

theorem allOdd (k t : ℕ) (ht : 0 < t) :
    value k (2^k*t-1) = 3^k*t-1 ∧ coefficient k (2^k*t-1) = 3^k := by
  induction k generalizing t with
  | zero => simp [value, coefficient]
  | succ k ih =>
    have hp : 2^(k+1)*t = 2^k*(2*t) := by rw [pow_succ]; ring
    obtain ⟨hv, hc⟩ := ih (2*t) (by omega)
    rw [hp, value, coefficient, hv, hc]
    have he : 3^k*(2*t)=2*(3^k*t) := by ring
    rw [he]
    have hpos : 0 < 3^k*t := Nat.mul_pos (Nat.pow_pos (by decide)) ht
    have hodd : (2*(3^k*t)-1)%2 ≠ 0 := by omega
    have hr : 3^(k+1)*t = 3*(3^k*t) := by rw [pow_succ]; ring
    unfold shortcut multiplier
    simp only [if_neg hodd]
    constructor
    · rw [hr]
      omega
    · rw [pow_succ, Nat.mul_comm]

theorem value_add (k j n : ℕ) :
    value (k+j) n = value j (value k n) := by
  induction j with
  | zero => rfl
  | succ j ih =>
    change shortcut (value (k+j) n) = shortcut (value j (value k n))
    rw [ih]

theorem lowerAfterSteps (j n : ℕ) : n ≤ 2^j*value j n := by
  induction j with
  | zero => simp [value]
  | succ j ih =>
    have h : value j n ≤ 2*shortcut (value j n) := by
      unfold shortcut
      split <;> omega
    calc
      n ≤ 2^j*value j n := ih
      _ ≤ 2^j*(2*shortcut (value j n)) := Nat.mul_le_mul_left _ h
      _ = 2^(j+1)*value (j+1) n := by rw [pow_succ, value]; ring

theorem allOddNoDescent (k d : ℕ) (hk : k ≤ d) :
    2^d-1 ≤ value k (2^d-1) := by
  have hpow : 2^d = 2^k*2^(d-k) := by rw [← pow_add, Nat.add_sub_of_le hk]
  have hfactor : 2^k ≤ 3^k := Nat.pow_le_pow_left (by decide) _
  conv_rhs => rw [hpow, (allOdd k (2^(d-k)) (Nat.two_pow_pos _)).1]
  exact Nat.sub_le_sub_right (hpow ▸ Nat.mul_le_mul_right (2^(d-k)) hfactor) 1

theorem evenDepthPowerGap (m : ℕ) :
    2^m*(2^(2*m)-1) ≤ 3^(2*m)-1 := by
  have h8 : 2^m*2^(2*m)=8^m := by
    rw [pow_mul, ← mul_pow]
    rfl
  have h9 : 3^(2*m)=9^m := by rw [pow_mul]; rfl
  have h89 : 8^m ≤ 9^m := Nat.pow_le_pow_left (by decide) _
  have hp : 0 < 2^m := Nat.two_pow_pos _
  have hx : 2^m*(2^(2*m)-1)+2^m=8^m := by
    rw [← h8, ← Nat.mul_succ]
    congr 1
    have := Nat.two_pow_pos (2*m)
    omega
  omega

theorem plateauNoDescent (m k : ℕ) (hk : k ≤ 3*m) :
    2^(2*m)-1 ≤ value k (2^(2*m)-1) := by
  by_cases he : k ≤ 2*m
  · exact allOddNoDescent k (2*m) he
  · let j := k-2*m
    have hj : j ≤ m := by dsimp [j]; omega
    have hsplit : 2*m+j = k := by dsimp [j]; omega
    have ho : value (2*m) (2^(2*m)-1)=3^(2*m)-1 := by
      simpa using (allOdd (2*m) 1 (by decide)).1
    rw [← hsplit, value_add, ho]
    have hg : 2^j*(2^(2*m)-1) ≤ 3^(2*m)-1 :=
      (Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) hj)).trans
        (evenDepthPowerGap m)
    have hs := hg.trans (lowerAfterSteps j (3^(2*m)-1))
    by_contra! h
    exact (not_lt_of_ge hs) (Nat.mul_lt_mul_of_pos_left h (Nat.two_pow_pos _))

theorem plateauRepresentative (m d : ℕ) (hd : 2*m ≤ d) :
    (2^(2*m)-1) % 2^d = 2^(2*m)-1 := by
  apply Nat.mod_eq_of_lt
  have hp := Nat.two_pow_pos (2*m)
  have hle : 2^(2*m) ≤ 2^d := Nat.pow_le_pow_right (by decide) hd
  omega

theorem plateauSurvives (m d : ℕ) (hm : 1 ≤ m)
    (hl : 2*m ≤ d) (hu : d ≤ 3*m) :
    let n := 2^(2*m)-1
    1 < n ∧ n % 2^d = n ∧ ∀ k ≤ d, n ≤ value k n := by
  have hpow : 2^2 ≤ 2^(2*m) := Nat.pow_le_pow_right (by decide) (by omega)
  exact ⟨by omega, plateauRepresentative m d hl,
    fun k hk => plateauNoDescent m k (hk.trans hu)⟩

#print axioms plateauNoDescent
#print axioms plateauRepresentative
#print axioms plateauSurvives

end ResidueDescent
