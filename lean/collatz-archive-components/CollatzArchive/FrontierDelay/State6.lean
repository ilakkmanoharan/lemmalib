import Lean
import CollatzArchive.FrontierDelay.Ordinary
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.State5

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L77-L82
-/

namespace CollatzFrontierDelay

theorem state6 (q : Nat) : iterate 6 (2048*q+41) = 6912*q+142 := by
  unfold iterate
  rw [state5]
  unfold ordinary
  split <;> omega

end CollatzFrontierDelay
