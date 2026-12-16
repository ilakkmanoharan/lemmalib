import Lean
import CollatzArchive.FrontierDelay.Ordinary

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L8-L11
-/

namespace CollatzFrontierDelay

def iterate : Nat → Nat → Nat
  | 0, n => n
  | k+1, n => ordinary (iterate k n)

end CollatzFrontierDelay
