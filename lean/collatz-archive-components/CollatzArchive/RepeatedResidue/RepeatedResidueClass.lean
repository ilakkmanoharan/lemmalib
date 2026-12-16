import CollatzArchive.RepeatedResidue.Coprime
import CollatzArchive.RepeatedResidue.CoprimeSymm
import CollatzArchive.RepeatedResidue.CoprimeDvdOfDvdMulLeft
import CollatzArchive.RepeatedResidue.System
import CollatzArchive.RepeatedResidue.SystemState
import CollatzArchive.RepeatedResidue.SystemPrefixMultiplier
import CollatzArchive.RepeatedResidue.SystemPrefixOffset
import CollatzArchive.RepeatedResidue.CoprimePowerLeft
import CollatzArchive.RepeatedResidue.BlockResiduesIff
import CollatzArchive.RepeatedResidue.PrefixAffine
import CollatzArchive.RepeatedResidue.PrefixMultiplierCoprime
import CollatzArchive.RepeatedResidue.SystemScaledGap

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L138-L183
-/

namespace RepeatedResidue
local notation "ℤ" => Int
local notation "ℕ" => Nat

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

end RepeatedResidue
