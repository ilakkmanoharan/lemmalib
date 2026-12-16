/-
The Universe as Computation, exact predictive closure (UAC-005, UAC-014–019).
Research program: Ilakkuvaselvi Manoharan
Independent Researcher, Naperville, Illinois, USA
ORCID: https://orcid.org/0009-0008-8073-5416
AI assistance: Lean implementation drafted with Codex.
-/
import Mathlib.Logic.Function.Iterate
import Mathlib.Probability.ProbabilityMassFunction.Constructions

open Function

namespace UniverseAsComputation

theorem semiconj_iff_all_iterates {X Y : Type*} {q : X → Y} {F : X → X} {G : Y → Y} :
    Semiconj q F G ↔ ∀ n : ℕ, Semiconj q F^[n] G^[n] := by
  constructor
  · intro h n
    exact h.iterate_right n
  · intro h
    simpa using h 1

/-- Projected transition distributions are constant on the fibers of the coarse map. -/
def StrongLumpable {X Y : Type*} (q : X → Y) (P : X → PMF X) : Prop :=
  ∀ ⦃x z⦄, q x = q z → (P x).map q = (P z).map q

/-- Equality at one step for every starting distribution. -/
def Intertwines {X Y : Type*} (q : X → Y) (P : X → PMF X) (Q : Y → PMF Y) : Prop :=
  ∀ μ : PMF X, (μ.bind P).map q = (μ.map q).bind Q

variable {X Y : Type*} {q : X → Y} {P : X → PMF X} {Q : Y → PMF Y}

theorem intertwines_iff_rows :
    Intertwines q P Q ↔ ∀ x : X, (P x).map q = Q (q x) := by
  constructor
  · intro h x
    simpa only [PMF.pure_bind, PMF.pure_map] using h (PMF.pure x)
  · intro h μ
    rw [PMF.map_bind, PMF.bind_map]
    exact congrArg (fun rows : X → PMF Y => μ.bind rows) (funext h)

theorem lumpable_of_intertwines (h : Intertwines q P Q) : StrongLumpable q P := by
  intro x z hq
  have hrows := intertwines_iff_rows.mp h
  rw [hrows x, hrows z, hq]

theorem intertwines_of_section (h : StrongLumpable q P)
    {s : Y → X} (hs : RightInverse s q) :
    Intertwines q P (fun y => (P (s y)).map q) := by
  apply intertwines_iff_rows.mpr
  intro x
  exact h (hs (q x)).symm

theorem kernel_unique (hq : Surjective q)
    {Q₁ Q₂ : Y → PMF Y} (h₁ : Intertwines q P Q₁) (h₂ : Intertwines q P Q₂) :
    Q₁ = Q₂ := by
  funext y
  obtain ⟨x, rfl⟩ := hq y
  exact (intertwines_iff_rows.mp h₁ x).symm.trans (intertwines_iff_rows.mp h₂ x)

theorem strongLumpable_iff_existsUnique_intertwines (hq : Surjective q) :
    StrongLumpable q P ↔ ∃! Q : Y → PMF Y, Intertwines q P Q := by
  constructor
  · intro h
    obtain ⟨s, hs⟩ := hq.hasRightInverse
    have hQ := intertwines_of_section h hs
    exact ⟨_, hQ, fun _ hQ' => kernel_unique hq hQ' hQ⟩
  · rintro ⟨Q, hQ, _⟩
    exact lumpable_of_intertwines hQ

theorem intertwines_iff_all_horizons :
    Intertwines q P Q ↔
      ∀ n : ℕ, ∀ μ : PMF X,
        (((fun p : PMF X => p.bind P)^[n]) μ).map q =
          ((fun p : PMF Y => p.bind Q)^[n]) (μ.map q) := by
  simpa only [Intertwines, Semiconj] using
    (semiconj_iff_all_iterates (q := PMF.map q)
      (F := fun p : PMF X => p.bind P) (G := fun p : PMF Y => p.bind Q))

theorem strongLumpable_iff_existsUnique_all_horizons (hq : Surjective q) :
    StrongLumpable q P ↔ ∃! Q : Y → PMF Y, ∀ n : ℕ, ∀ μ : PMF X,
      (((fun p : PMF X => p.bind P)^[n]) μ).map q =
        ((fun p : PMF Y => p.bind Q)^[n]) (μ.map q) := by
  rw [strongLumpable_iff_existsUnique_intertwines hq]
  simp_rw [intertwines_iff_all_horizons]

#print axioms semiconj_iff_all_iterates
#print axioms intertwines_iff_rows
#print axioms lumpable_of_intertwines
#print axioms intertwines_of_section
#print axioms kernel_unique
#print axioms strongLumpable_iff_existsUnique_intertwines
#print axioms intertwines_iff_all_horizons
#print axioms strongLumpable_iff_existsUnique_all_horizons

end UniverseAsComputation
