#!/usr/bin/env bash
set -euo pipefail

sources=$(cd -- "$(dirname -- "$0")" && pwd)
checker_pin=2284bb8dec40de4bd9dbedced6f1f3ae121463a3
formal_pin=9097e2f90e66d2f6244209cb1c07f7120d17ec53
mathlib_pin=0df444a360eaa60ab8c11dca51a86af692955474
target=CollatzConjecture.collatz_conjecture
stage=$(mktemp -d)
trap 'rm -rf -- "$stage"' EXIT

if [ "$#" -eq 2 ]; then
  formal=$(cd -- "$1" && pwd)
  checker=$(cd -- "$2" && pwd)
  test "$(git -C "$formal" rev-parse HEAD)" = "$formal_pin"
  test "$(git -C "$formal/.lake/packages/mathlib" rev-parse HEAD)" = "$mathlib_pin"
  git -C "$formal" show "$formal_pin:FormalConjectures/Wikipedia/CollatzConjecture.lean" > "$stage/FormalCollatz.lean"
  for suffix in R3 R3.H1.R1.H2.R1 R3.H1.R3.H2.R2; do
    git -C "$checker" show "$checker_pin:reductions/$target.$suffix.lean" > "$stage/$suffix.lean"
  done
elif [ "$#" -eq 3 ] && [ "$1" = --cached ]; then
  snapshot=$2
  project_cache=$3
  test "$(git -C "$project_cache/.lake/packages/mathlib" rev-parse HEAD)" = "$mathlib_pin"
  cp "$snapshot"/{FormalCollatz,R3,R3.H1.R1.H2.R1,R3.H1.R3.H2.R2}.lean "$stage/"
else
  printf 'Usage: bash verify.sh /path/to/formal-conjectures /path/to/open-math-agents\n' >&2
  exit 2
fi

{
  cat <<'LEAN'
import Mathlib.Algebra.Ring.Parity
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.Ring
import Lean.Elab.Tactic.Omega

namespace CollatzConjecture
LEAN
  awk '/^def collatzStep / {printing=1} printing && /^\/--/ {exit} printing {print}' "$stage/FormalCollatz.lean"
  printf '\nend CollatzConjecture\n\n'
  cat <<'LEAN'
namespace OMA.R_CollatzConjecture_collatz_conjecture_R3
open CollatzConjecture
LEAN
  awk '/^lemma reaches_one_after_step / {printing=1} printing && /^lemma exists_odd_iterate / {exit} printing {print}' "$stage/R3.lean"
  printf '\nend OMA.R_CollatzConjecture_collatz_conjecture_R3\n\n'
  cat <<'LEAN'
namespace OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R1_H2_R1
open CollatzConjecture Classical
LEAN
  awk '/^def H2 : Prop :=/ {printing=1} printing && /^theorem main/ {exit} printing {print}' "$stage/R3.H1.R1.H2.R1.lean"
  printf '\nend OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R1_H2_R1\n\n'
  cat <<'LEAN'
namespace OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2
open CollatzConjecture Classical
open scoped BigOperators
LEAN
  awk '/^lemma reaches_one_iff_of_coalesce / {printing=1} printing && /^lemma collatzStep_zero / {exit} printing {print}' "$stage/R3.H1.R3.H2.R2.lean"
  awk '/^def H2 : Prop :=/ {printing=1} printing && /^theorem main/ {exit} printing {print}' "$stage/R3.H1.R3.H2.R2.lean"
  printf '\nend OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2\n\n'
  sed '/^import /d' "$sources/parity/$target.R3.H1.R1.H2.R1.H2.R2.lean" "$sources/mixed/$target.R3.H1.R3.H2.R2.H2.R2.lean"
  cat <<'LEAN'

#print axioms OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R1_H2_R1_H2_R2.main
#print axioms OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2_H2_R2.join_mod32_7
#print axioms OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2_H2_R2.join_mod64_24
#print axioms OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2_H2_R2.join_mod64_47
#print axioms OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2_H2_R2.no_mismatch_at_joined_residue
#print axioms OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2_H2_R2.main
LEAN
} > "$stage/Replay.lean"

flags=(-j 2 -DElab.async=false -DautoImplicit=false -DrelaxedAutoImplicit=false -DwarningAsError=true)
if [ "$#" -eq 3 ]; then
  export LEAN_PATH="$project_cache/.lake/build/lib/lean"
  for package in "$project_cache"/.lake/packages/*; do
    if [ -d "$package/.lake/build/lib/lean" ]; then
      LEAN_PATH="$LEAN_PATH:$package/.lake/build/lib/lean"
    fi
  done
  lean="$HOME/.elan/toolchains/leanprover--lean4---v4.33.1/bin/lean"
  "$lean" --version
  "$lean" "${flags[@]}" "$stage/Replay.lean"
else
  cd -- "$formal"
  lake env lean --version
  lake env lean "${flags[@]}" "$stage/Replay.lean"
fi
