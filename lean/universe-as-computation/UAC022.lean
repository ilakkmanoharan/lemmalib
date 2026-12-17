import ExactClosure

/-!
# Composition of strongly lumpable scales

Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416. OpenAI Codex assisted with the formalization.

The UAC-022 corollaries use the previously checked PMF formulation
of strong lumpability.
-/

open Function

namespace UniverseAsComputation

variable {X Y Z : Type*}
variable {q : X → Y} {r : Y → Z}
variable {P : X → PMF X} {Q : Y → PMF Y} {R : Z → PMF Z}

/-- Exact distribution intertwining composes through three state types. -/
theorem composeIntertwines (hq : Intertwines q P Q) (hr : Intertwines r Q R) :
    Intertwines (r ∘ q) P R := by
  intro μ
  calc
    (μ.bind P).map (r ∘ q) = ((μ.bind P).map q).map r :=
      (PMF.map_comp q (μ.bind P) r).symm
    _ = ((μ.map q).bind Q).map r := congrArg (PMF.map r) (hq μ)
    _ = ((μ.map q).map r).bind R := hr (μ.map q)
    _ = (μ.map (r ∘ q)).bind R :=
      congrArg (fun ν => ν.bind R) (PMF.map_comp q μ r)

/-- Two exact stages produce a strongly lumpable composite. -/
theorem composeStrongLumpable (hq : Intertwines q P Q) (hr : Intertwines r Q R) :
    StrongLumpable (r ∘ q) P :=
  lumpable_of_intertwines (composeIntertwines hq hr)

/-- If both coarse maps are surjective, the resulting macro kernel is unique. -/
theorem composeUniqueKernel (qSurj : Surjective q) (rSurj : Surjective r)
    (hq : Intertwines q P Q) (hr : Intertwines r Q R) :
    ∃! S : Z → PMF Z, Intertwines (r ∘ q) P S := by
  have hR := composeIntertwines hq hr
  exact ⟨R, hR, fun _ hS => kernel_unique (rSurj.comp qSurj) hS hR⟩

#print axioms composeIntertwines
#print axioms composeStrongLumpable
#print axioms composeUniqueKernel

/-- Concrete identity kernels on three distinct finite types, with surjective coarse maps. -/
theorem finiteThreeStageExample :
    ∃ (q : Fin 3 → Bool) (r : Bool → Unit), Surjective q ∧ Surjective r ∧
      ∃! S : Unit → PMF Unit, Intertwines (r ∘ q) (fun i : Fin 3 => PMF.pure i) S := by
  let q : Fin 3 → Bool := fun n => decide (n.val ≠ 0)
  let r : Bool → Unit := fun _ => ()
  have hq : Surjective q := by
    intro b
    cases b
    · exact ⟨0, rfl⟩
    · exact ⟨1, rfl⟩
  have hr : Surjective r := by
    intro u
    cases u
    exact ⟨false, rfl⟩
  have hqI : Intertwines q (fun i => PMF.pure i) (fun b => PMF.pure b) :=
    intertwines_iff_rows.mpr (fun i => PMF.pure_map q i)
  have hrI : Intertwines r (fun b => PMF.pure b) (fun u => PMF.pure u) :=
    intertwines_iff_rows.mpr (fun b => PMF.pure_map r b)
  exact ⟨q, r, hq, hr, composeUniqueKernel hq hr hqI hrI⟩

#print axioms finiteThreeStageExample

end UniverseAsComputation
