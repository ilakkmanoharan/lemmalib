/-!
Exact repeated-factor residues for integer branch maps with unit multipliers.

Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416. OpenAI Codex assisted with formalization.
-/

namespace RepeatedResidue

local notation "ℤ" => Int
local notation "ℕ" => Nat

def Coprime (a b : ℤ) : Prop := ∃ u v : ℤ, u * a + v * b = 1

private theorem Coprime.symm {a b : ℤ} (h : Coprime a b) : Coprime b a := by
  obtain ⟨u, v, huv⟩ := h
  exact ⟨v, u, by simpa [Int.add_comm] using huv⟩

private theorem Coprime.mul_left {a b m : ℤ} (ha : Coprime a m) (hb : Coprime b m) :
    Coprime (a * b) m := by
  obtain ⟨u, v, huv⟩ := ha
  obtain ⟨s, t, hst⟩ := hb
  refine ⟨u * s, u * a * t + v * s * b + v * t * m, ?_⟩
  calc
    _ = (u * a + v * m) * (s * b + t * m) := by grind
    _ = 1 := by rw [huv, hst, Int.one_mul]

private theorem Coprime.dvd_of_dvd_mul_left {m a x : ℤ} (h : Coprime m a)
    (hd : m ∣ a * x) : m ∣ x := by
  obtain ⟨v, u, hvu⟩ := h
  obtain ⟨q, hq⟩ := hd
  refine ⟨v * x + u * q, ?_⟩
  calc
    x = (v * m + u * a) * x := by rw [hvu, Int.one_mul]
    _ = v * m * x + u * (a * x) := by grind
    _ = _ := by rw [hq]; grind

structure System where
  modulus : ℤ
  modulus_ne_zero : modulus ≠ 0
  multiplier : ℤ → ℤ
  offset : ℤ → ℤ
  step : ℤ → ℤ
  coprime : ∀ r, Coprime (multiplier r) modulus
  step_eq : ∀ n, modulus * step n = multiplier (n % modulus) * n + offset (n % modulus)

def System.state (S : System) (seed : ℤ) : ℕ → ℤ
  | 0 => seed
  | k + 1 => S.step (S.state seed k)

def System.prefixMultiplier (S : System) (seed : ℤ) : ℕ → ℤ
  | 0 => 1
  | k + 1 => S.multiplier (S.state seed k % S.modulus) * S.prefixMultiplier seed k

def System.prefixOffset (S : System) (seed : ℤ) : ℕ → ℤ
  | 0 => 0
  | k + 1 => S.multiplier (S.state seed k % S.modulus) * S.prefixOffset seed k +
      S.offset (S.state seed k % S.modulus) * S.modulus ^ k

private theorem coprime_power_left {a b : ℤ} (coprime : Coprime a b) (k : ℕ) :
    Coprime (a ^ k) b := by
  induction k with
  | zero => exact ⟨1, 0, by simp⟩
  | succ k ih => rw [Int.pow_succ]; exact ih.mul_left coprime

theorem block_residues_iff (S : System) (x y : ℤ) (p q k : ℕ) :
    (∀ t < k, S.state x (p + t) % S.modulus = S.state y (q + t) % S.modulus) ↔
      S.modulus ^ k ∣ S.state y q - S.state x p := by
  induction k generalizing p q with
  | zero => simp
  | succ k ih =>
    have step_gap (head : S.state x p % S.modulus = S.state y q % S.modulus) :
        S.modulus * (S.state y (q + 1) - S.state x (p + 1)) =
          S.multiplier (S.state x p % S.modulus) * (S.state y q - S.state x p) := by
      simp only [System.state, Int.mul_sub, S.step_eq, ← head]
      grind
    constructor
    · intro sameLabels
      have head : S.state x p % S.modulus = S.state y q % S.modulus := by
        simpa using sameLabels 0 (Nat.succ_pos k)
      have rest := (ih (p + 1) (q + 1)).mp (by
        intro t ht
        simpa only [show p + 1 + t = p + (t + 1) by omega,
          show q + 1 + t = q + (t + 1) by omega] using sameLabels (t + 1) (by omega))
      have scaled : S.modulus ^ (k + 1) ∣
          S.modulus * (S.state y (q + 1) - S.state x (p + 1)) := by
        rw [Int.pow_succ']
        exact Int.mul_dvd_mul_left _ rest
      rw [step_gap head] at scaled
      exact (coprime_power_left (S.coprime _).symm (k + 1)).dvd_of_dvd_mul_left scaled
    · intro difference
      have oneDvd : S.modulus ∣ S.modulus ^ (k + 1) := ⟨S.modulus ^ k, Int.pow_succ' _ _⟩
      have head : S.state x p % S.modulus = S.state y q % S.modulus := by
        symm
        apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
        exact Int.emod_eq_zero_of_dvd (Int.dvd_trans oneDvd difference)
      have scaled : S.modulus ^ (k + 1) ∣
          S.modulus * (S.state y (q + 1) - S.state x (p + 1)) := by
        rw [step_gap head]
        exact Int.dvd_mul_of_dvd_right difference
      rw [Int.pow_succ'] at scaled
      have tail := (ih (p + 1) (q + 1)).mpr
        (Int.dvd_of_mul_dvd_mul_left S.modulus_ne_zero scaled)
      intro t ht
      cases t with
      | zero => simpa using head
      | succ t =>
        simpa only [show p + 1 + t = p + (t + 1) by omega,
          show q + 1 + t = q + (t + 1) by omega] using tail t (by omega)

theorem prefix_affine (S : System) (seed : ℤ) (k : ℕ) :
    S.modulus ^ k * S.state seed k = S.prefixMultiplier seed k * seed + S.prefixOffset seed k := by
  induction k with
  | zero => simp [System.state, System.prefixOffset, System.prefixMultiplier]
  | succ k ih =>
    calc
      S.modulus ^ (k + 1) * S.state seed (k + 1) =
          S.modulus ^ k * (S.modulus * S.step (S.state seed k)) := by
        simp only [System.state, Int.pow_succ, Int.mul_assoc]
      _ = S.multiplier (S.state seed k % S.modulus) *
            (S.modulus ^ k * S.state seed k) +
          S.offset (S.state seed k % S.modulus) * S.modulus ^ k := by rw [S.step_eq]; grind
      _ = S.prefixMultiplier seed (k + 1) * seed + S.prefixOffset seed (k + 1) := by
        rw [ih]
        simp only [System.prefixMultiplier, System.prefixOffset]
        grind

theorem prefix_multiplier_coprime (S : System) (seed : ℤ) (k : ℕ) :
    Coprime (S.prefixMultiplier seed k) S.modulus := by
  induction k with
  | zero => exact ⟨1, 0, by simp [System.prefixMultiplier]⟩
  | succ k ih => exact (S.coprime _).mul_left ih

def System.scaledGap (S : System) (knownSeed seed : ℤ) (i j : ℕ) : ℤ :=
  (S.prefixMultiplier knownSeed j * seed + S.prefixOffset knownSeed j) -
    S.modulus ^ (j - i) * (S.prefixMultiplier knownSeed i * seed + S.prefixOffset knownSeed i)

/-- The cleared affine gap test recovers the exact realizing class of the prefix through
the later matching factor. The coefficients are taken from the itinerary of `knownSeed`. -/
theorem repeated_residue_class (S : System) (knownSeed seed : ℤ) {i j length : ℕ} (ordered : i < j)
    (sameLabels : ∀ t < length,
      S.state knownSeed (i + t) % S.modulus = S.state knownSeed (j + t) % S.modulus) :
    S.modulus ^ (j + length) ∣ S.scaledGap knownSeed seed i j ↔
      S.modulus ^ (j + length) ∣ seed - knownSeed := by
  let coefficient := S.prefixMultiplier knownSeed j - S.modulus ^ (j - i) * S.prefixMultiplier knownSeed i
  have knownGap := (block_residues_iff S knownSeed knownSeed i j length).mp sameLabels
  have productPower : S.modulus ^ (j - i) * S.modulus ^ i = S.modulus ^ j := by
    rw [← Int.pow_add, Nat.sub_add_cancel (Nat.le_of_lt ordered)]
  have scaledKnown : S.scaledGap knownSeed knownSeed i j =
      S.modulus ^ j * (S.state knownSeed j - S.state knownSeed i) := by
    rw [System.scaledGap, ← prefix_affine, ← prefix_affine, ← Int.mul_assoc, productPower, Int.mul_sub]
  have dvdKnown : S.modulus ^ (j + length) ∣ S.scaledGap knownSeed knownSeed i j := by
    rw [scaledKnown, Int.pow_add]
    exact Int.mul_dvd_mul_left _ knownGap
  have linear : S.scaledGap knownSeed seed i j - S.scaledGap knownSeed knownSeed i j =
      coefficient * (seed - knownSeed) := by
    dsimp only [System.scaledGap, coefficient]
    grind
  have unitCoeff : Coprime coefficient S.modulus := by
    obtain ⟨u, v, huv⟩ := prefix_multiplier_coprime S knownSeed j
    refine ⟨u, v + u * (S.modulus ^ (j - i - 1) * S.prefixMultiplier knownSeed i), ?_⟩
    have hp : S.modulus ^ (j - i) = S.modulus ^ (j - i - 1) * S.modulus := by
      calc
        S.modulus ^ (j - i) = S.modulus ^ ((j - i - 1) + 1) := by congr 1; omega
        _ = _ := Int.pow_succ _ _
    show u * coefficient + _ = 1
    dsimp only [coefficient]
    rw [hp]
    calc
      _ = u * S.prefixMultiplier knownSeed j + v * S.modulus := by grind
      _ = 1 := huv
  constructor
  · intro h
    have scaled := Int.dvd_sub h dvdKnown
    rw [linear] at scaled
    exact (coprime_power_left unitCoeff.symm _).dvd_of_dvd_mul_left scaled
  · intro h
    have difference : S.modulus ^ (j + length) ∣
        S.scaledGap knownSeed seed i j - S.scaledGap knownSeed knownSeed i j := by
      rw [linear]
      exact Int.dvd_mul_of_dvd_right h
    simpa only [Int.sub_add_cancel] using Int.dvd_add difference dvdKnown

theorem repeated_factor_iff (S : System) (knownSeed seed : ℤ) {i j length : ℕ} (ordered : i < j)
    (sameLabels : ∀ t < length,
      S.state knownSeed (i + t) % S.modulus = S.state knownSeed (j + t) % S.modulus) :
    S.modulus ^ (j + length) ∣ S.scaledGap knownSeed seed i j ↔
      ∀ t < j + length, S.state knownSeed t % S.modulus = S.state seed t % S.modulus := by
  have residues := block_residues_iff S knownSeed seed 0 0 (j + length)
  simpa [System.state] using (repeated_residue_class S knownSeed seed ordered sameLabels).trans residues.symm

#print axioms block_residues_iff
#print axioms prefix_affine
#print axioms prefix_multiplier_coprime
#print axioms repeated_residue_class
#print axioms repeated_factor_iff

end RepeatedResidue
