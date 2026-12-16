module

public import Init
public import Solution.Encoding.Digit
public import Solution.Encoding.Seed
public import Solution.Encoding.SeedValid
public import Solution.Inverse.Child
public import Solution.Inverse.ChildInjective
public import Solution.Inverse.ChildSpec

/-!
# Encoding · SeedsDistinct

Collatz research modules extracted from `Solution`.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416.
-/

public section

set_option autoImplicit false

namespace CollatzQuota

/-- The code is injective at each depth. -/
theorem seeds_distinct {u v : List Digit} (hl : u.length = v.length)
    (hs : seed u = seed v) : u = v := by
  induction u generalizing v with
  | nil => simpa using hl.symm
  | cons a u ih =>
    cases v with
    | nil => simp at hl
    | cons b v =>
      have hlen : u.length = v.length := by simpa using hl
      have ha := (CollatzQuota.Internal.child_spec (CollatzQuota.Internal.seed_valid u).1 (CollatzQuota.Internal.seed_valid u).2 a).2.2.1
      have hb := (CollatzQuota.Internal.child_spec (CollatzQuota.Internal.seed_valid v).1 (CollatzQuota.Internal.seed_valid v).2 b).2.2.1
      change child (seed u) a = child (seed v) b at hs
      have ht : seed u = seed v := by rw [← ha, ← hb, hs]
      have he := ih hlen ht
      subst v
      have hd := CollatzQuota.Internal.child_injective (CollatzQuota.Internal.seed_valid u).1 (CollatzQuota.Internal.seed_valid u).2 hs
      subst b
      rfl

end CollatzQuota
