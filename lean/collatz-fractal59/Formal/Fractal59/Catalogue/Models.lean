import Lean
import Formal.Fractal59.Core.CycleCertificate
import Formal.Fractal59.Core.DistinctFrom
import Formal.Fractal59.Core.Iteration
import Formal.Fractal59.Core.WellFormed
import Formal.Fractal59.Models.Rule01
import Formal.Fractal59.Models.Rule02
import Formal.Fractal59.Models.Rule03
import Formal.Fractal59.Models.Rule04
import Formal.Fractal59.Models.Rule05
import Formal.Fractal59.Models.Rule06
import Formal.Fractal59.Models.Rule07
import Formal.Fractal59.Models.Rule08
import Formal.Fractal59.Models.Rule09
import Formal.Fractal59.Models.Rule10
import Formal.Fractal59.Models.Rule11
import Formal.Fractal59.Models.Rule12
import Formal.Fractal59.Models.Rule13
import Formal.Fractal59.Models.Rule14
import Formal.Fractal59.Models.Rule15
import Formal.Fractal59.Models.Rule16
import Formal.Fractal59.Models.Rule17
import Formal.Fractal59.Models.Rule18
import Formal.Fractal59.Models.Rule19
import Formal.Fractal59.Models.Rule20
import Formal.Fractal59.Models.Rule21
import Formal.Fractal59.Models.Rule22
import Formal.Fractal59.Models.Rule23
import Formal.Fractal59.Models.Rule24
import Formal.Fractal59.Models.Rule25
import Formal.Fractal59.Models.Rule26
import Formal.Fractal59.Models.Rule27
import Formal.Fractal59.Models.Rule28
import Formal.Fractal59.Models.Rule29
import Formal.Fractal59.Models.Rule30
import Formal.Fractal59.Models.Rule31
import Formal.Fractal59.Models.Rule32
import Formal.Fractal59.Models.Rule33
import Formal.Fractal59.Models.Rule34
import Formal.Fractal59.Models.Rule35
import Formal.Fractal59.Models.Rule36
import Formal.Fractal59.Models.Rule37
import Formal.Fractal59.Models.Rule38
import Formal.Fractal59.Models.Rule39
import Formal.Fractal59.Models.Rule40
import Formal.Fractal59.Models.Rule41
import Formal.Fractal59.Models.Rule42
import Formal.Fractal59.Models.Rule43
import Formal.Fractal59.Models.Rule44
import Formal.Fractal59.Models.Rule45
import Formal.Fractal59.Models.Rule46
import Formal.Fractal59.Models.Rule47
import Formal.Fractal59.Models.Rule48
import Formal.Fractal59.Models.Rule49
import Formal.Fractal59.Models.Rule50
import Formal.Fractal59.Models.Rule51
import Formal.Fractal59.Models.Rule52
import Formal.Fractal59.Models.Rule53
import Formal.Fractal59.Models.Rule54
import Formal.Fractal59.Models.Rule55
import Formal.Fractal59.Models.Rule56
import Formal.Fractal59.Models.Rule57
import Formal.Fractal59.Models.Rule58
import Formal.Fractal59.Models.Rule59

/-!
# Catalogue · Models

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

def catalogue : List Rule :=
  [rule01, rule02, rule03, rule04, rule05, rule06, rule07, rule08, rule09, rule10,
   rule11, rule12, rule13, rule14, rule15, rule16, rule17, rule18, rule19, rule20,
   rule21, rule22, rule23, rule24, rule25, rule26, rule27, rule28, rule29, rule30,
   rule31, rule32, rule33, rule34, rule35, rule36, rule37, rule38, rule39, rule40,
   rule41, rule42, rule43, rule44, rule45, rule46, rule47, rule48, rule49, rule50,
   rule51, rule52, rule53, rule54, rule55, rule56, rule57, rule58, rule59]

theorem catalogue_size : catalogue.length = 59 := by decide

end Fractal59
