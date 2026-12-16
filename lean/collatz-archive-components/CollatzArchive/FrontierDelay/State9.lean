import Lean
import CollatzArchive.FrontierDelay.Ordinary
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.State8

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L110-L115
-/

namespace CollatzFrontierDelay

theorem state9 (q : Nat) : iterate 9 (2048*q+41) = 5184*q+107 := by
  unfold iterate
  rw [state8]
  unfold ordinary
  split <;> omega

end CollatzFrontierDelay
