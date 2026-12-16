import CollatzArchive.RepeatedResidue.System
import CollatzArchive.RepeatedResidue.SystemPrefixMultiplier
import CollatzArchive.RepeatedResidue.SystemPrefixOffset

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L134-L137
-/

namespace RepeatedResidue
local notation "ℤ" => Int
local notation "ℕ" => Nat

def System.scaledGap (S : System) (knownSeed seed : ℤ) (i j : ℕ) : ℤ :=
  (S.prefixMultiplier knownSeed j * seed + S.prefixOffset knownSeed j) -
    S.modulus ^ (j - i) * (S.prefixMultiplier knownSeed i * seed + S.prefixOffset knownSeed i)

end RepeatedResidue
