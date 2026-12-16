import Lean
import CollatzArchive.OrbitIntersection.Step
import CollatzArchive.OrbitIntersection.AffineStep

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L161-L176
-/

namespace CollatzOrbitIntersection

theorem affineStep_apply (a b q : Nat) (ha : a % 2 = 0) :
    step (a*q+b) = (affineStep a b).1*q+(affineStep a b).2 := by
  have ha2 : a = 2*(a/2) := by omega
  have hm : a*q = 2*((a/2)*q) := by rw [←Nat.mul_assoc, ←ha2]
  rw [hm]
  unfold affineStep
  by_cases hb : b % 2 = 0
  · simp only [if_pos hb]
    generalize (a/2)*q = x
    unfold step
    split <;> omega
  · simp only [if_neg hb, Nat.mul_assoc]
    generalize (a/2)*q = x
    unfold step
    split <;> omega

end CollatzOrbitIntersection
