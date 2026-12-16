import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.WellFormed

/-!
# Core · RuleStepPositive

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

theorem Rule.step_positive (rule : Rule) (hw : rule.WellFormed)
    (n : Nat) (hn : 0 < n) : 0 < rule.step n := by
  let r : Fin rule.modulus := ⟨n % rule.modulus, Nat.mod_lt _ hw.1⟩
  obtain ⟨ha, hb⟩ := hw.2 r
  change 0 < rule.a r.val * (n / rule.modulus) + rule.b r.val
  by_cases hr : 0 < r.val
  · have h := hb hr
    omega
  · have hr0 : n % rule.modulus = 0 := by
      change ¬ 0 < n % rule.modulus at hr
      omega
    have hq : 0 < n / rule.modulus := by
      by_cases hz : n / rule.modulus = 0
      · have heq := Nat.mod_add_div n rule.modulus
        rw [hr0, hz, Nat.mul_zero, Nat.zero_add] at heq
        omega
      · exact Nat.pos_of_ne_zero hz
    have h := Nat.mul_pos ha hq
    omega

end Fractal59
