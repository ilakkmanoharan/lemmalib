import Fractal59

/-!
# Boundary seed for the Hilbert octant map
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA
ORCID 0009-0008-8073-5416
-/

namespace HilbertOctantBasin

open Fractal59

set_option maxRecDepth 10000
set_option maxHeartbeats 1000000

def boundary : Nat := 8^18 - 15

theorem boundary_first_block_grows :
    boundary < iterate rule30.step 20 boundary := by
  decide +kernel

theorem boundary_no_early_entry :
    (List.range 55).all (fun k => decide (iterate rule30.step k boundary ∉ rule30.cycle)) =
      true := by
  decide +kernel

theorem boundary_entry :
    iterate rule30.step 55 boundary ∈ rule30.cycle := by
  decide +kernel

#print axioms boundary_first_block_grows
#print axioms boundary_no_early_entry
#print axioms boundary_entry

end HilbertOctantBasin
