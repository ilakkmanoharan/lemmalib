import CollatzArchive.RepeatedResidue.System
import CollatzArchive.RepeatedResidue.SystemState

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L55-L59
-/

namespace RepeatedResidue
local notation "ℤ" => Int
local notation "ℕ" => Nat

def System.prefixOffset (S : System) (seed : ℤ) : ℕ → ℤ
  | 0 => 0
  | k + 1 => S.multiplier (S.state seed k % S.modulus) * S.prefixOffset seed k +
      S.offset (S.state seed k % S.modulus) * S.modulus ^ k

end RepeatedResidue
