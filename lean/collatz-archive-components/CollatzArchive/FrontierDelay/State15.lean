import Lean
import CollatzArchive.FrontierDelay.Ordinary
import CollatzArchive.FrontierDelay.Iterate
import CollatzArchive.FrontierDelay.State14

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L176-L181
-/

namespace CollatzFrontierDelay

theorem state15 (q : Nat) : iterate 15 (2048*q+41) = 17496*q+364 := by
  unfold iterate
  rw [state14]
  unfold ordinary
  split <;> omega

end CollatzFrontierDelay
