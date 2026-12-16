import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Lean.Elab.Tactic.Omega
import CollatzArchive.HalvingBlocks.Orbit
import CollatzArchive.HalvingBlocks.OddRun

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean#L99-L125
-/

namespace CollatzFoundations

/-- The paired odd step and first halving repeat exactly `r` times. The first
`r - 1` pairs end at an odd state when `r > 0`, and the last pair ends at an even state. -/
theorem shortcut_odd_run_parities (x r u : ℕ) (hx : x + 1 = 2 ^ r * u)
    (hu : u % 2 = 1) :
    (∀ t : ℕ, t < r → orbit x (2 * t) % 2 = 1) ∧
      orbit x (2 * r) % 2 = 0 := by
  constructor
  · intro t ht
    have hpow : 2 ^ t * 2 ^ (r - t) = 2 ^ r := by
      rw [← pow_add, show t + (r - t) = r by omega]
    have hfactor : x + 1 = 2 ^ t * (2 ^ (r - t) * u) := by
      rw [← Nat.mul_assoc, hpow]
      exact hx
    have h := odd_run x t _ hfactor
    obtain ⟨d, hd⟩ : ∃ d : ℕ, r - t = d + 1 := ⟨r - t - 1, by omega⟩
    rw [hd, pow_succ, show 3 ^ t * (2 ^ d * 2 * u) = 2 * (3 ^ t * 2 ^ d * u) by ring] at h
    omega
  · have hp : ∀ t : ℕ, 3 ^ t % 2 = 1 := by
      intro t
      induction t with
      | zero => decide
      | succ t ih => rw [pow_succ, Nat.mul_mod, ih]
    have h := odd_run x r u hx
    have hm : (3 ^ r * u) % 2 = 1 := by
      rw [Nat.mul_mod, hp r, hu]
    omega

end CollatzFoundations
