#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 2 ]; then
  printf 'Usage: bash verify.sh /path/to/formal-conjectures /path/to/open-math-agents\n' >&2
  exit 2
fi

sources=$(cd -- "$(dirname -- "$0")" && pwd)
formal_conjectures=$(cd -- "$1" && pwd)
left_to_solve=$(cd -- "$2" && pwd)
formal_pin=9097e2f90e66d2f6244209cb1c07f7120d17ec53
checker_pin=8e4bac0a3114f77bb77394cca4ad9e1d600a9ff0
mathlib_pin=0df444a360eaa60ab8c11dca51a86af692955474
target=CollatzConjecture.collatz_conjecture

test "$(git -C "$formal_conjectures" rev-parse HEAD)" = "$formal_pin"
test "$(git -C "$formal_conjectures/.lake/packages/mathlib" rev-parse HEAD)" = "$mathlib_pin"
stage=$(mktemp -d)
trap 'rm -rf -- "$stage"' EXIT
for suffix in R3 R3.H1.R4 R1.H2.R1.H3.R3; do
  git -C "$left_to_solve" show "$checker_pin:reductions/$target.$suffix.lean" > "$stage/$suffix.lean"
done
{
  cat <<'LEAN'
import Mathlib.Algebra.Ring.Parity
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Nat.Basic
import Mathlib.Data.Rat.Lemmas
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Lean.Elab.Tactic.Omega

namespace CollatzConjecture
LEAN
  git -C "$formal_conjectures" show "$formal_pin:FormalConjectures/Wikipedia/CollatzConjecture.lean" |
    awk '/^def collatzStep / {printing = 1} printing && /^\/--/ {exit} printing {print}'
  printf '\nend CollatzConjecture\n'

  # Keep the merged density reductions and expand the exact root type.
  sed '/^import /d; s/type_of% @CollatzConjecture\.collatz_conjecture/(∀ n : ℕ, n > 0 → ∃ m, collatzStep^[m] n = 1)/' \
    "$stage/R3.lean" "$stage/R3.H1.R4.lean"

  # Keep the registered cycle corridor as written in the merged parent.
  printf '\nnamespace OMA.R_CollatzConjecture_collatz_conjecture_R1_H2_R1_H3_R3\nopen CollatzConjecture\n'
  awk '/^def H3 : Prop :=/ {printing = 1} printing && /^    ∃ i/ {print; exit} printing {print}' \
    "$stage/R1.H2.R1.H3.R3.lean"
  printf '\nend OMA.R_CollatzConjecture_collatz_conjecture_R1_H2_R1_H3_R3\n'

  for name in AsynchronousPair CommonTarget CycleModThree \
    "$target.R3.H1.R4.H2.R3" "$target.R1.H2.R1.H3.R3.H3.R3"; do
    printf '\n'
    sed '/^import /d; s/type_of% @CollatzConjecture\.collatz_conjecture/(∀ n : ℕ, n > 0 → ∃ m, collatzStep^[m] n = 1)/' \
      "$sources/$name.lean"
  done
  cat <<'LEAN'

#print axioms OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R4_H2_R3.main
#print axioms OMA.R_CollatzConjecture_collatz_conjecture_R1_H2_R1_H3_R3_H3_R3.main
LEAN
} > "$stage/Replay.lean"

cd -- "$formal_conjectures"
lake env lean --version
lake env lean -j 2 -DElab.async=false -DautoImplicit=false \
  -DrelaxedAutoImplicit=false -DwarningAsError=true "$stage/Replay.lean"
