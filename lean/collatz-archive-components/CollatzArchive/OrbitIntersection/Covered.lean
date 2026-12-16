import Lean
import CollatzArchive.OrbitIntersection.Orbit
import CollatzArchive.OrbitIntersection.Valid
import CollatzArchive.OrbitIntersection.ValidSound
import CollatzArchive.OrbitIntersection.Survivors
import CollatzArchive.OrbitIntersection.DefinitionCertificate
import CollatzArchive.OrbitIntersection.Coverage

/-!
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA.
ORCID 0009-0008-8073-5416.

Source: https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L663-L670
-/

namespace CollatzOrbitIntersection

theorem covered (n : Nat) (hc : n % 36 ∈ ([7,19,23,31] : List Nat))
    (hr : n % 4608 ∉ survivors) :
    ∃ m f b : Nat, 0 < m ∧ m < n ∧ m%3 ≠ 0 ∧ orbit f n = orbit b m := by
  have hr36 : (n % 4608) % 36 = n % 36 := by omega
  have h := coverage ⟨n%4608, Nat.mod_lt _ (by decide)⟩ (hr36 ▸ hc) hr
  have hn : 4608*(n/4608)+(n%4608) = n := by omega
  simpa only [hn] using valid_sound 4608 (n%4608) (n/4608) _ h

end CollatzOrbitIntersection
