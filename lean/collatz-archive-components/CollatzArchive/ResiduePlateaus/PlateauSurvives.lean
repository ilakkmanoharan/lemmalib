import Mathlib.Tactic.Ring
import CollatzArchive.ResiduePlateaus.Value
import CollatzArchive.ResiduePlateaus.PlateauNoDescent
import CollatzArchive.ResiduePlateaus.PlateauRepresentative

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L113-L120
-/

namespace ResidueDescent

theorem plateauSurvives (m d : ℕ) (hm : 1 ≤ m)
    (hl : 2*m ≤ d) (hu : d ≤ 3*m) :
    let n := 2^(2*m)-1
    1 < n ∧ n % 2^d = n ∧ ∀ k ≤ d, n ≤ value k n := by
  have hpow : 2^2 ≤ 2^(2*m) := Nat.pow_le_pow_right (by decide) (by omega)
  exact ⟨by omega, plateauRepresentative m d hl,
    fun k hk => plateauNoDescent m k (hk.trans hu)⟩

end ResidueDescent
