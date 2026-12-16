import Init

/-!
# ExistsLeastOfExists

Collatz research modules extracted from `Formal.HarmonicCriterion`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

namespace CollatzHarmonicCriterion

theorem exists_least_of_exists (p : Nat → Prop) (hex : ∃ n, p n) :
    ∃ m, p m ∧ ∀ n, p n → m ≤ n := by
  obtain ⟨a, ha⟩ := hex
  induction a using Nat.strongRecOn with
  | ind a ih =>
    by_cases h : ∃ n < a, p n
    · obtain ⟨n, hn, hpn⟩ := h
      exact ih n hn hpn
    · refine ⟨a, ha, fun n hpn => ?_⟩
      by_cases hn : n < a
      · exact False.elim (h ⟨n, hn, hpn⟩)
      · omega

end CollatzHarmonicCriterion
