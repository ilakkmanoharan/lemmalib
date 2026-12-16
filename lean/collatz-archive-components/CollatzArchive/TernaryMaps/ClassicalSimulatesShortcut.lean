import Lean
import CollatzArchive.TernaryMaps.ClassicalStep
import CollatzArchive.TernaryMaps.ShortcutStep
import CollatzArchive.TernaryMaps.Orbit

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/CollatzMaps.lean#L56-L62
-/

namespace LemmaPilot.Collatz

theorem classical_simulates_shortcut (n : Nat) :
    ∃ t, (t = 1 ∨ t = 2) ∧ orbit classicalStep t n = shortcutStep n := by
  by_cases he : n % 2 = 0
  · exact ⟨1, Or.inl rfl, by simp [orbit, classicalStep, shortcutStep, he]⟩
  · have he' : (3 * n + 1) % 2 = 0 := by omega
    exact ⟨2, Or.inr rfl, by simp [orbit, classicalStep, shortcutStep, he, he']⟩

end LemmaPilot.Collatz
