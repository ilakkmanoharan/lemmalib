import Lean

/-!
# Core · Iteration

Collatz research modules extracted from `Formal.Fractal59`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

set_option maxRecDepth 16384
set_option maxHeartbeats 0

namespace Fractal59

structure Rule where
  name : String
  modulus : Nat
  a : Nat → Nat
  b : Nat → Nat
  cycle : List Nat

def Rule.step (rule : Rule) (n : Nat) : Nat :=
  let r := n % rule.modulus
  rule.a r * (n / rule.modulus) + rule.b r

def iterate (f : Nat → Nat) : Nat → Nat → Nat
  | 0, n => n
  | k + 1, n => iterate f k (f n)

def trace (f : Nat → Nat) : Nat → Nat → List Nat
  | 0, _ => []
  | k + 1, n => n :: trace f k (f n)

end Fractal59
