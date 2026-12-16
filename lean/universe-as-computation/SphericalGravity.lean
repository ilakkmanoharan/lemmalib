import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# UAC-065–067: Spherical Newtonian gravity and the Earth–Mars comparison

By Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA.
ORCID: 0009-0008-8073-5416. AI assisted with formalization.

The potential and acceleration formulas are inputs of the spherical Newtonian model.
The numerical inputs preserve the manuscript's precision and units from NASA's
Mars/Earth Comparison: https://nssdc.gsfc.nasa.gov/planetary/factsheet/marsfact.html
-/

namespace UAC.SphericalGravity

noncomputable section

def meanDensity (mass radius : ℝ) : ℝ :=
  mass / (4 * Real.pi * radius ^ 3 / 3)

def potential (G mass radius : ℝ) : ℝ := -(G * mass) / radius

def surfaceGravity (G mass radius : ℝ) : ℝ := G * mass / radius ^ 2

/-- Magnitude of the radial acceleration gradient, in reciprocal seconds squared. -/
def tidalMagnitude (G mass radius : ℝ) : ℝ := 2 * G * mass / radius ^ 3

theorem surfaceGravity_eq_density (G mass radius : ℝ) (hr : 0 < radius) :
    surfaceGravity G mass radius =
      (4 * Real.pi * G / 3) * meanDensity mass radius * radius := by
  unfold surfaceGravity meanDensity
  field_simp [ne_of_gt hr, ne_of_gt Real.pi_pos]

theorem tidalMagnitude_eq_density (G mass radius : ℝ) (hr : 0 < radius) :
    tidalMagnitude G mass radius =
      (8 * Real.pi * G / 3) * meanDensity mass radius := by
  unfold tidalMagnitude meanDensity
  field_simp [ne_of_gt hr, ne_of_gt Real.pi_pos]
  ring

theorem hasDerivAt_potential (G mass radius : ℝ) (hr : 0 < radius) :
    HasDerivAt (potential G mass) (surfaceGravity G mass radius) radius := by
  change HasDerivAt (fun x : ℝ => -(G * mass) / x) (surfaceGravity G mass radius) radius
  simpa [surfaceGravity] using
    (hasDerivAt_const radius (-(G * mass))).fun_div (hasDerivAt_id radius) (ne_of_gt hr)

theorem hasDerivAt_surfaceGravity (G mass radius : ℝ) (hr : 0 < radius) :
    HasDerivAt (surfaceGravity G mass) (-(tidalMagnitude G mass radius)) radius := by
  have hpow : HasDerivAt (fun x : ℝ => x ^ 2) (2 * radius) radius := by
    simpa using (hasDerivAt_pow 2 radius)
  have hdiv := (hasDerivAt_const radius (G * mass)).fun_div hpow
    (pow_ne_zero 2 (ne_of_gt hr))
  have heq : (0 * radius ^ 2 - G * mass * (2 * radius)) / (radius ^ 2) ^ 2 =
      -(tidalMagnitude G mass radius) := by
    unfold tidalMagnitude
    field_simp [ne_of_gt hr]
    ring
  rw [heq] at hdiv
  exact hdiv

theorem hasDerivAt_deriv_potential (G mass radius : ℝ) (hr : 0 < radius) :
    HasDerivAt (deriv (potential G mass)) (-(tidalMagnitude G mass radius)) radius := by
  apply (hasDerivAt_surfaceGravity G mass radius hr).congr_of_eventuallyEq
  filter_upwards [Ioi_mem_nhds hr] with x hx
  exact (hasDerivAt_potential G mass x hx).deriv

theorem potential_deriv_signs (G mass radius : ℝ)
    (hG : 0 < G) (hm : 0 < mass) (hr : 0 < radius) :
    0 < deriv (potential G mass) radius ∧
      deriv (deriv (potential G mass)) radius < 0 := by
  rw [(hasDerivAt_potential G mass radius hr).deriv,
    (hasDerivAt_deriv_potential G mass radius hr).deriv]
  constructor
  · exact div_pos (mul_pos hG hm) (pow_pos hr 2)
  · exact neg_lt_zero.mpr (div_pos (mul_pos (mul_pos (by norm_num) hG) hm) (pow_pos hr 3))

end

-- Masses in 10²⁴ kg and volumetric mean radii in km. Common unit factors cancel.
def earthMass : ℚ := 59722 / 10000
def marsMass : ℚ := 64169 / 100000
def earthRadius : ℚ := 63710 / 10
def marsRadius : ℚ := 33895 / 10

theorem inverse_power_ratio (C M₁ M₂ R₁ R₂ : ℚ) (n : ℕ)
    (hC : C ≠ 0) (hM₂ : M₂ ≠ 0) (hR₁ : R₁ ≠ 0) (hR₂ : R₂ ≠ 0) :
    (C * M₁ / R₁ ^ n) / (C * M₂ / R₂ ^ n) = (M₁ / M₂) * (R₂ / R₁) ^ n := by
  rw [div_pow]
  field_simp [hC, hM₂, hR₁, hR₂]

def earthMarsGravityRatio : ℚ := (earthMass / marsMass) * (marsRadius / earthRadius) ^ 2

def earthMarsTidalRatio : ℚ := (earthMass / marsMass) * (marsRadius / earthRadius) ^ 3

theorem earthMarsGravityRatio_interval :
    (262 / 100 : ℚ) < earthMarsGravityRatio ∧ earthMarsGravityRatio < 265 / 100 := by
  norm_num [earthMarsGravityRatio, earthMass, marsMass, earthRadius, marsRadius]

theorem earthMarsTidalRatio_interval :
    (139 / 100 : ℚ) < earthMarsTidalRatio ∧ earthMarsTidalRatio < 142 / 100 := by
  norm_num [earthMarsTidalRatio, earthMass, marsMass, earthRadius, marsRadius]

#print axioms surfaceGravity_eq_density
#print axioms tidalMagnitude_eq_density
#print axioms hasDerivAt_potential
#print axioms hasDerivAt_deriv_potential
#print axioms potential_deriv_signs
#print axioms inverse_power_ratio
#print axioms earthMarsGravityRatio_interval
#print axioms earthMarsTidalRatio_interval

end UAC.SphericalGravity
