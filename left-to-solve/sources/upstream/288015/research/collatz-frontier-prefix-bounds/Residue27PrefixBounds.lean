import PrefixBounds
import CollatzFrontierDelay
import CollatzTailDensity

/-!
Transport of the finite word bound to the shifted residue-27 Collatz family.
Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA.
ORCID: 0009-0008-8073-5416. OpenAI Codex assisted with the formalization.
-/

namespace CollatzPrefixBounds

open Function Finset CollatzTailDensity
open scoped BigOperators

def parityPositions (length seed : ℕ) : Finset ℕ :=
  (Finset.range length).filter (fun i => shortcut^[i] seed % 2 = 1)

theorem parityPositions_card (length seed : ℕ) :
    (parityPositions length seed).card = oddCount length seed := by
  induction length generalizing seed with
  | zero => simp [parityPositions, oddCount]
  | succ length ih =>
    simp only [parityPositions, Finset.card_filter] at ih ⊢
    rw [Finset.sum_range_succ', oddCount]
    have htail : (∑ i ∈ Finset.range length, if shortcut^[i + 1] seed % 2 = 1 then 1 else 0) =
        oddCount length (shortcut seed) := ih (shortcut seed)
    rw [htail, Function.iterate_zero_apply]
    by_cases h : seed % 2 = 0
    · simp [h]
    · have hodd : seed % 2 = 1 := by omega
      simp [hodd, Nat.add_comm]

private theorem affine_parity (offset slope q : ℕ) (hslope : slope % 2 = 1) :
    (offset + slope * q) % 2 = (offset % 2 + q % 2) % 2 := by
  rw [Nat.add_mod, Nat.mul_mod, hslope, Nat.one_mul, Nat.mod_mod]

private theorem shortcut_affine (offset slope : ℕ) :
    ∃ newOffset newSlope : ℕ, (slope % 2 = 1 → newSlope % 2 = 1) ∧
      ∀ q, shortcut (offset + 2 * (slope * q)) = newOffset + newSlope * q := by
  by_cases heven : offset % 2 = 0
  · refine ⟨offset / 2, slope, id, fun q => ?_⟩
    rw [shortcut, if_pos (by omega)]
    omega
  · refine ⟨(3 * offset + 1) / 2, 3 * slope, by omega, fun q => ?_⟩
    rw [shortcut, if_neg (by omega), Nat.mul_assoc]
    omega

private theorem affine_parity_inj (length offset slope q r : ℕ) (hslope : slope % 2 = 1)
    (hq : q < 2 ^ length) (hr : r < 2 ^ length)
    (hparity : ∀ i < length, shortcut^[i] (offset + slope * q) % 2 =
      shortcut^[i] (offset + slope * r) % 2) : q = r := by
  induction length generalizing offset slope q r with
  | zero => simp only [pow_zero] at hq hr; omega
  | succ length ih =>
    have hfirst := hparity 0 (by omega)
    simp only [Function.iterate_zero_apply, affine_parity offset slope _ hslope] at hfirst
    have hresidue : q % 2 = r % 2 := by omega
    let digit := q % 2
    obtain ⟨newOffset, newSlope, hnew, hstep⟩ := shortcut_affine (offset + slope * digit) slope
    have hrepr (v : ℕ) (hv : v % 2 = digit) :
        offset + slope * v = (offset + slope * digit) + 2 * (slope * (v / 2)) := by
      conv_lhs => rw [show v = digit + 2 * (v / 2) by omega, Nat.mul_add]
      ring
    have htail (i : ℕ) (hi : i < length) :
        shortcut^[i] (newOffset + newSlope * (q / 2)) % 2 =
          shortcut^[i] (newOffset + newSlope * (r / 2)) % 2 := by
      have h := hparity (i + 1) (by omega)
      rw [Function.iterate_succ_apply, Function.iterate_succ_apply, hrepr q rfl,
        hrepr r hresidue.symm, hstep, hstep] at h
      exact h
    rw [pow_succ] at hq hr
    have hhalf := ih newOffset newSlope (q / 2) (r / 2) (hnew hslope)
      (by omega) (by omega) htail
    omega

theorem affine_parity_positions_bijOn (length offset slope : ℕ) (hslope : slope % 2 = 1) :
    Set.BijOn (fun q => parityPositions length (offset + slope * q))
      (↑(Finset.range (2 ^ length)) : Set ℕ)
      (↑(Finset.range length).powerset : Set (Finset ℕ)) := by
  have maps : Set.MapsTo (fun q => parityPositions length (offset + slope * q))
      (↑(Finset.range (2 ^ length)) : Set ℕ)
      (↑(Finset.range length).powerset : Set (Finset ℕ)) := by
    intro q hq
    exact Finset.mem_powerset.mpr (Finset.filter_subset _ _)
  have injective : Set.InjOn (fun q => parityPositions length (offset + slope * q))
      (↑(Finset.range (2 ^ length)) : Set ℕ) := by
    intro q hq r hr hsame
    apply affine_parity_inj length offset slope q r hslope
      (Finset.mem_range.mp hq) (Finset.mem_range.mp hr)
    intro i hi
    have h := Finset.ext_iff.mp hsame i
    simp only [parityPositions, Finset.mem_filter, Finset.mem_range, hi, true_and] at h
    omega
  refine ⟨maps, injective, Finset.surjOn_of_injOn_of_card_le _ maps injective ?_⟩
  simp

private theorem ordinary_equiv (x : ℕ) : CollatzFrontierDelay.ordinary x = ordinary x := by
  simp [CollatzFrontierDelay.ordinary, ordinary, Nat.even_iff]

private theorem iterate_equiv (length x : ℕ) :
    ordinary^[length] x = CollatzFrontierDelay.iterate length x := by
  induction length with
  | zero => rfl
  | succ length ih =>
    rw [Function.iterate_succ_apply', ih, CollatzFrontierDelay.iterate, ordinary_equiv]

private theorem evenCount_equiv (length x : ℕ) :
    evenCount length x = CollatzFrontierDelay.evenCount length x := by
  induction length with
  | zero => simp [evenCount, CollatzFrontierDelay.evenCount]
  | succ length ih =>
    unfold evenCount at ih ⊢
    simp only [Finset.card_filter] at ih ⊢
    rw [Finset.sum_range_succ, ih, iterate_equiv, CollatzFrontierDelay.evenCount]

def badCofactors (k : ℕ) : Finset ℕ :=
  (Finset.range (2 ^ (27 * k))).filter (fun q => ∀ m ≤ 19 + 54 * k,
    44 * evenCount m (41 + 6144 * q) < 27 * m + 10)

theorem residue27_bounded_exception_count (k : ℕ) :
    2 * (badCofactors k).card ≤ 3 * 2 ^ (26 * k) := by
  let t := 27 * k
  let word := fun q => parityPositions t (137 + 19683 * q)
  let endpointWords := (Finset.range t).powerset.filter
    (fun odds => 17 * t < 27 * odds.card + 39)
  have bij := affine_parity_positions_bijOn t 137 19683 (by decide)
  have wordBound : Set.MapsTo word (↑(badCofactors k) : Set ℕ)
      (↑endpointWords : Set (Finset ℕ)) := by
    intro q hq
    obtain ⟨hqr, hnonwitness⟩ := Finset.mem_filter.mp hq
    have hstart : 41 + 6144 * q = 2048 * (3 * q) + 41 := by omega
    have hstate : ordinary^[19] (41 + 6144 * q) = 137 + 19683 * q := by
      rw [iterate_equiv, hstart, CollatzFrontierDelay.state19]
      omega
    have hcount : evenCount 19 (41 + 6144 * q) = 11 := by
      rw [evenCount_equiv, hstart, CollatzFrontierDelay.count19]
    let odd := oddCount t (137 + 19683 * q)
    have hodd : odd ≤ t := by
      change oddCount t (137 + 19683 * q) ≤ t
      rw [← parityPositions_card]
      simpa [parityPositions] using Finset.card_filter_le (s := Finset.range t)
        (p := fun i => shortcut^[i] (137 + 19683 * q) % 2 = 1)
    have hendCount : evenCount (19 + (t + odd)) (41 + 6144 * q) = 11 + t := by
      rw [count_add, hcount, hstate, (shortcut_prefix t (137 + 19683 * q)).2]
    have hend := hnonwitness (19 + (t + odd)) (by dsimp [t] at *; omega)
    rw [hendCount] at hend
    refine Finset.mem_filter.mpr ⟨bij.mapsTo hqr, ?_⟩
    change 17 * t < 27 * (parityPositions t (137 + 19683 * q)).card + 39
    rw [parityPositions_card]
    omega
  have wordInjective : Set.InjOn word (↑(badCofactors k) : Set ℕ) := by
    intro q hq r hr hsame
    exact bij.injOn (Finset.mem_filter.mp hq).1 (Finset.mem_filter.mp hr).1 hsame
  exact (Nat.mul_le_mul_left _ (Finset.card_le_card_of_injOn word wordBound wordInjective)).trans
    (endpoint_filter_bound k)

#print axioms parityPositions_card
#print axioms affine_parity_positions_bijOn
#print axioms residue27_bounded_exception_count

end CollatzPrefixBounds
