import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.NumberTheory.FLT.Basic
import BealComponents.Arithmetic.AdmissibleGtTwo
import BealComponents.Arithmetic.PositiveFinsetGcd
import BealComponents.Arithmetic.CommonPrimeIffGcdGtOne
import BealComponents.Arithmetic.PairwiseOfPrimitivePowerSum
import BealComponents.SignatureAssembly.NormalizedBealIff
import BealComponents.SignatureAssembly.NormalizedPrimitiveExclusion
import FormalConjectures.Wikipedia.BealConjecture

/-
Copied or adapted from formal research by Ilakkuvaselvi Manoharan.
Independent Researcher, Naperville, Illinois, USA. ORCID 0009-0008-8073-5416.
OpenAI Codex assisted with the modular split. See the component register for provenance.
-/

namespace BealResearch

theorem primitive_exclusion_iff_beal :
    NormalizedPrimitiveExclusion ↔ BealConjecture.bealConjecture := by
  rw [← normalized_beal_iff]
  constructor
  · intro h a b c x y z ha hb hc hx hy hz heq
    by_contra hnot
    have hpos := Internal.positive_finset_gcd (b := b) (c := c) ha
    have hgone : Finset.gcd {a, b, c} id = 1 := by omega
    have hx' : x ≠ 0 := by have := admissible_gt_two hx; omega
    have hy' : y ≠ 0 := by have := admissible_gt_two hy; omega
    have hz' : z ≠ 0 := by have := admissible_gt_two hz; omega
    obtain ⟨hab, hac, hbc⟩ := pairwise_of_primitive_power_sum hx' hy' hz' ha hgone heq
    exact h ha hb hc hx hy hz hab hac hbc heq
  · intro h a b c x y z ha hb hc hx hy hz hab _ _ heq
    obtain ⟨p, hp, hpa, hpb, _⟩ :=
      (common_prime_iff_gcd_gt_one ha).mpr (h ha hb hc hx hy hz heq)
    have hd := Nat.dvd_gcd hpa hpb
    change a.gcd b = 1 at hab
    rw [hab] at hd
    exact (not_le_of_gt hp.one_lt) (Nat.le_of_dvd (by decide) hd)

end BealResearch
