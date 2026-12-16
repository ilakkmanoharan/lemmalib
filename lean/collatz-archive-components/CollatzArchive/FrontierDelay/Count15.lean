import Lean
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.EvenCount
import CollatzArchive.FrontierDelay.State14
import CollatzArchive.FrontierDelay.Count14

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L182-L186
-/

namespace CollatzFrontierDelay

theorem count15 (q : Nat) : evenCount 15 (2048*q+41) = 8 := by
  unfold evenCount
  rw [count14, state14]
  split <;> omega

end CollatzFrontierDelay
