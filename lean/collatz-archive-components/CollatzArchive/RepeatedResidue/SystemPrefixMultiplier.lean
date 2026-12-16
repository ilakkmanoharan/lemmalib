import CollatzArchive.RepeatedResidue.System
import CollatzArchive.RepeatedResidue.SystemState

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L51-L54
-/

namespace RepeatedResidue
local notation "ℤ" => Int
local notation "ℕ" => Nat

def System.prefixMultiplier (S : System) (seed : ℤ) : ℕ → ℤ
  | 0 => 1
  | k + 1 => S.multiplier (S.state seed k % S.modulus) * S.prefixMultiplier seed k

end RepeatedResidue
