import ExactClosure

/-!
# Stationary and periodic distributions under exact coarse-graining

Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416. OpenAI Codex assisted with the formalization.

The UAC-023 corollaries use the previously checked PMF formulation
of strong lumpability.
-/

open Function

namespace UniverseAsComputation

variable {X Y : Type*}
variable {q : X → Y}
variable {P : X → PMF X} {Q : Y → PMF Y}

/-- A stationary start projects to a stationary macro distribution. -/
theorem stationaryPMFProjects {μ : PMF X} (hq : Intertwines q P Q)
    (hstationary : μ.bind P = μ) :
    (μ.map q).bind Q = μ.map q := by
  simpa only [hstationary] using (hq μ).symm

/-- Every return time of a micro distribution is also a macro return time. -/
theorem periodicPMFProjects {μ : PMF X} (hq : Intertwines q P Q)
    (n : ℕ) (hperiod : ((fun p : PMF X => p.bind P)^[n]) μ = μ) :
    ((fun p : PMF Y => p.bind Q)^[n]) (μ.map q) = μ.map q := by
  have h := intertwines_iff_all_horizons.mp hq n μ
  simpa only [hperiod] using h.symm

/-- A stationary macro distribution can have a nonstationary lift. -/
theorem stationaryMacroHasNonstationaryLift :
    ∃ (q : Bool → Unit) (P : Bool → PMF Bool) (Q : Unit → PMF Unit) (μ : PMF Bool),
      Intertwines q P Q ∧ (μ.map q).bind Q = μ.map q ∧ μ.bind P ≠ μ := by
  refine ⟨fun _ => (), fun _ => PMF.pure true, fun _ => PMF.pure (),
    PMF.pure false, ?_, ?_, ?_⟩
  · apply intertwines_iff_rows.mpr
    intro x
    exact PMF.pure_map (fun _ : Bool => ()) true
  · simp only [PMF.pure_map, PMF.pure_bind]
  · rw [PMF.pure_bind]
    intro h
    have hfalse := congrArg (fun p : PMF Bool => p false) h
    simp [PMF.pure_apply] at hfalse

#print axioms stationaryPMFProjects
#print axioms periodicPMFProjects
#print axioms stationaryMacroHasNonstationaryLift

end UniverseAsComputation
