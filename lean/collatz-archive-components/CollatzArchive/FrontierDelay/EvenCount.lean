import Lean
import CollatzArchive.FrontierDelay.Iterate

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L12-L15
-/

namespace CollatzFrontierDelay

def evenCount : Nat → Nat → Nat
  | 0, _ => 0
  | k+1, n => evenCount k n + (if iterate k n % 2 = 0 then 1 else 0)

end CollatzFrontierDelay
