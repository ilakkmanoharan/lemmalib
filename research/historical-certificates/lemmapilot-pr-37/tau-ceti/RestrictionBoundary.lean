/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ilakkuvaselvi Manoharan
-/
module

public import TauCeti.Logic.Propositional.Restriction

/-!
# Boundary agreement for restriction

The list-based source is Ilakkuvaselvi Manoharan's
`SatBoundary.residual_eq_of_agree_on_boundary`.
-/

public section

open Std.Sat (Literal)

namespace TauCeti.Propositional.CNF

variable {V : Type*} [DecidableEq V] {U : Finset V} {ρ : V → Bool} {l : Literal V}

private theorem mem_assignment_image :
    l ∈ U.image (fun v ↦ (v, ρ v)) ↔ l.1 ∈ U ∧ ρ l.1 = l.2 := by
  constructor
  · intro h
    obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp h
    exact ⟨hv, rfl⟩
  · rintro ⟨hv, hρ⟩
    exact Finset.mem_image.mpr ⟨l.1, hv, Prod.ext rfl hρ⟩

private theorem mem_negated_assignment_image :
    l ∈ (U.image (fun v ↦ (v, ρ v))).image Literal.negate ↔
      l.1 ∈ U ∧ ρ l.1 = l.negate.2 := by
  constructor
  · intro h
    obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp h
    simpa only [Literal.negate_fst, Literal.negate_negate] using mem_assignment_image.mp hk
  · intro h
    exact Finset.mem_image.mpr ⟨l.negate,
      mem_assignment_image.mpr (by simpa only [Literal.negate_fst] using h),
      Literal.negate_negate l⟩

/-- Restrictions agree when the assignments satisfy every fully assigned clause and agree on
the assigned variables in clauses that also contain an unassigned variable. -/
theorem restrict_eq_of_agree_on_boundary (F : CNF V) (U : Finset V) (τ σ : V → Bool)
    (hτ : ∀ C ∈ F, C.vars ⊆ U → Satisfies τ C)
    (hσ : ∀ C ∈ F, C.vars ⊆ U → Satisfies σ C)
    (agree : ∀ v ∈ U, (∃ C ∈ F, v ∈ C.vars ∧ ∃ w ∈ C.vars, w ∉ U) → τ v = σ v) :
    F.restrict (U.image fun v ↦ (v, τ v)) = F.restrict (U.image fun v ↦ (v, σ v)) := by
  have inclusion {a b : V → Bool} (ha : ∀ C ∈ F, C.vars ⊆ U → Satisfies a C)
      (hab : ∀ v ∈ U, (∃ C ∈ F, v ∈ C.vars ∧ ∃ w ∈ C.vars, w ∉ U) → a v = b v) :
      F.restrict (U.image fun v ↦ (v, a v)) ⊆ F.restrict (U.image fun v ↦ (v, b v)) := by
    intro D hD
    obtain ⟨C, hC, hd, rfl⟩ := mem_restrict.mp hD
    have mixed : ∃ w ∈ C.vars, w ∉ U := by
      by_contra failure
      have full : C.vars ⊆ U := fun w hw ↦ by
        by_contra hwU
        exact failure ⟨w, hw, hwU⟩
      obtain ⟨k, hk, hka⟩ := satisfies_iff.mp (ha C hC full)
      exact Finset.disjoint_left.mp hd hk
        (mem_assignment_image.mpr ⟨full (Clause.mem_vars_of_mem hk), hka⟩)
    have same {k : Literal V} (hk : k ∈ C) (hu : k.1 ∈ U) : a k.1 = b k.1 :=
      hab k.1 hu ⟨C, hC, Clause.mem_vars_of_mem hk, mixed⟩
    refine mem_restrict.mpr ⟨C, hC, Finset.disjoint_left.mpr ?_, ?_⟩
    · intro k hk hkb
      obtain ⟨hu, hkb⟩ := mem_assignment_image.mp hkb
      exact Finset.disjoint_left.mp hd hk (mem_assignment_image.mpr ⟨hu, (same hk hu).trans hkb⟩)
    · ext k
      simp only [Finset.mem_sdiff, mem_negated_assignment_image]
      refine and_congr_right fun hk ↦ not_congr (and_congr_right fun hu ↦ ?_)
      rw [same hk hu]
  exact Finset.Subset.antisymm (inclusion hτ agree)
    (inclusion hσ fun v hv h ↦ (agree v hv h).symm)

end TauCeti.Propositional.CNF
