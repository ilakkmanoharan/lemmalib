import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring
import Lean.Elab.Tactic.Omega

/-!
Finite weighted word count for the Collatz shifted parity inequality.
Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA.
ORCID: 0009-0008-8073-5416. OpenAI Codex assisted with the formalization.
-/

namespace CollatzPrefixBounds

open Finset
open scoped BigOperators

def wordWeight (length oddCount : ℕ) : ℕ :=
  3 ^ oddCount * 2 ^ (length - oddCount)

theorem weighted_word_sum (positions : Finset ℕ) :
    (∑ odds ∈ positions.powerset, wordWeight positions.card odds.card) =
      5 ^ positions.card := by
  induction positions using Finset.induction_on with
  | empty => simp [wordWeight]
  | @insert position positions hposition ih =>
    rw [Finset.sum_powerset_insert hposition, Finset.card_insert_of_notMem hposition, pow_succ]
    have evenWeight : ∀ odds ∈ positions.powerset,
        wordWeight (positions.card + 1) odds.card = 2 * wordWeight positions.card odds.card := by
      intro odds hodds
      have hcard := Finset.card_le_card (Finset.mem_powerset.mp hodds)
      unfold wordWeight
      rw [show positions.card + 1 - odds.card = (positions.card - odds.card) + 1 by omega,
        pow_succ]
      ring
    have oddWeight : ∀ odds ∈ positions.powerset,
        wordWeight (positions.card + 1) (insert position odds).card =
          3 * wordWeight positions.card odds.card := by
      intro odds hodds
      have hnew : position ∉ odds := fun h => hposition (Finset.mem_powerset.mp hodds h)
      unfold wordWeight
      rw [Finset.card_insert_of_notMem hnew, Nat.add_sub_add_right, pow_succ]
      ring
    calc
      _ = 2 * (∑ odds ∈ positions.powerset, wordWeight positions.card odds.card) +
          3 * (∑ odds ∈ positions.powerset, wordWeight positions.card odds.card) := by
        rw [Finset.mul_sum, Finset.mul_sum]
        exact congrArg₂ (· + ·) (Finset.sum_congr rfl evenWeight) (Finset.sum_congr rfl oddWeight)
      _ = _ := by rw [ih]; ring

private theorem wordWeight_mono (length lower upper : ℕ)
    (hle : lower ≤ upper) (hupper : upper ≤ length) :
    wordWeight length lower ≤ wordWeight length upper := by
  have hpow : 2 ^ (upper - lower) ≤ 3 ^ (upper - lower) :=
    Nat.pow_le_pow_left (by decide : 2 ≤ 3) _
  unfold wordWeight
  calc
    _ = 3 ^ lower * 2 ^ (upper - lower) * 2 ^ (length - upper) := by
      rw [show length - lower = (upper - lower) + (length - upper) by omega, pow_add, mul_assoc]
    _ ≤ 3 ^ lower * 3 ^ (upper - lower) * 2 ^ (length - upper) :=
      Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hpow)
    _ = _ := by rw [← pow_add, show lower + (upper - lower) = upper by omega]

theorem arithmetic_margin : 2 * 5 ^ 27 < (2 : ℕ) ^ 37 * 3 ^ 17 := by decide

private theorem least_endpoint_weight (k oddCount : ℕ) (hlength : oddCount ≤ 27 * k)
    (hdebt : 17 * (27 * k) < 27 * oddCount + 39) :
    2 * (3 ^ (17 * k) * 2 ^ (10 * k)) ≤ 3 * wordWeight (27 * k) oddCount := by
  have h := wordWeight_mono (27 * k + 1) (17 * k) (oddCount + 1) (by omega) (by omega)
  unfold wordWeight at h ⊢
  rw [show 27 * k + 1 - 17 * k = 10 * k + 1 by omega, Nat.add_sub_add_right,
    pow_succ, pow_succ] at h
  simpa only [mul_assoc, mul_left_comm, mul_comm] using h

/-- A bound for any collection of length `27 * k` parity words with unpaid endpoint debt. -/
theorem endpoint_subset_bound (k : ℕ) (words : Finset (Finset ℕ))
    (hwords : words ⊆ (Finset.range (27 * k)).powerset)
    (hdebt : ∀ odds ∈ words, 17 * (27 * k) < 27 * odds.card + 39) :
    2 * words.card ≤ 3 * 2 ^ (26 * k) := by
  let common := 3 ^ (17 * k) * 2 ^ (10 * k)
  have hcommon : 0 < common := Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))
  have hsums : (∑ odds ∈ words, wordWeight (27 * k) odds.card) ≤ 5 ^ (27 * k) := by
    calc
      _ ≤ ∑ odds ∈ (Finset.range (27 * k)).powerset, wordWeight (27 * k) odds.card :=
        Finset.sum_le_sum_of_subset_of_nonneg hwords (fun _ _ _ => Nat.zero_le _)
      _ = _ := by simpa using weighted_word_sum (Finset.range (27 * k))
  have hpowers : 5 ^ (27 * k) ≤ common * 2 ^ (26 * k) := by
    have h := Nat.pow_le_pow_left (by decide : 5 ^ 27 ≤ 3 ^ 17 * 2 ^ 36) k
    rw [← pow_mul, mul_pow, ← pow_mul, ← pow_mul] at h
    simpa only [common, mul_assoc, ← pow_add, show 10 * k + 26 * k = 36 * k by omega] using h
  apply Nat.le_of_mul_le_mul_left (c := common) _ hcommon
  calc
    common * (2 * words.card) = ∑ _odds ∈ words, 2 * common := by simp; ring
    _ ≤ ∑ odds ∈ words, 3 * wordWeight (27 * k) odds.card := by
      apply Finset.sum_le_sum
      intro odds hodds
      have hsubset := Finset.mem_powerset.mp (hwords hodds)
      have hlength : odds.card ≤ 27 * k := by simpa using Finset.card_le_card hsubset
      exact least_endpoint_weight k odds.card hlength (hdebt odds hodds)
    _ = 3 * (∑ odds ∈ words, wordWeight (27 * k) odds.card) := by rw [Finset.mul_sum]
    _ ≤ 3 * 5 ^ (27 * k) := Nat.mul_le_mul_left _ hsums
    _ ≤ 3 * (common * 2 ^ (26 * k)) := Nat.mul_le_mul_left _ hpowers
    _ = common * (3 * 2 ^ (26 * k)) := by ring

theorem endpoint_filter_bound (k : ℕ) :
    2 * ((Finset.range (27 * k)).powerset.filter
      (fun odds => 17 * (27 * k) < 27 * odds.card + 39)).card ≤ 3 * 2 ^ (26 * k) :=
  endpoint_subset_bound k _ (Finset.filter_subset _ _) (fun _ h => (Finset.mem_filter.mp h).2)

#print axioms arithmetic_margin
#print axioms weighted_word_sum
#print axioms endpoint_subset_bound
#print axioms endpoint_filter_bound

end CollatzPrefixBounds
