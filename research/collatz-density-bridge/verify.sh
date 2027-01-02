#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 2 ] || [ "$#" -gt 3 ] || { [ "$#" -eq 3 ] && [ "$3" != --selective ]; }; then
  printf 'Usage: bash verify.sh /path/to/formal-conjectures /path/to/open-math-agents [--selective]\n' >&2
  exit 2
fi

source_dir=$(cd -- "$(dirname -- "$0")" && pwd)
formal_conjectures=$(cd -- "$1" && pwd)
left_to_solve=$(cd -- "$2" && pwd)
formal_pin=9097e2f90e66d2f6244209cb1c07f7120d17ec53
checker_pin=4ffecfb7dfc36e0d65a6517e556858640df9a22a
target=CollatzConjecture.collatz_conjecture
namespace=R_CollatzConjecture_collatz_conjecture
formal_source=FormalConjectures/Wikipedia/CollatzConjecture.lean

if [ "$(git -C "$formal_conjectures" rev-parse HEAD)" != "$formal_pin" ]; then
  printf 'Formal Conjectures must be checked out at %s\n' "$formal_pin" >&2
  exit 1
fi

stage=$(mktemp -d)
trap 'rm -rf -- "$stage"' EXIT
mkdir "$stage/OMAReductions"
cp "$source_dir"/{DensityBridge,OddCount,ExactTargets}.lean "$stage/"

for suffix in R3 R3.H2.R1 R3.H2.R2; do
  module="${namespace}_${suffix//./_}"
  git -C "$left_to_solve" show "$checker_pin:reductions/$target.$suffix.lean" \
    > "$stage/OMAReductions/$module.lean"
done

if [ "${3:-}" = --selective ]; then
  {
    cat <<'LEAN'
import Mathlib.Data.Nat.Count
import Mathlib.Algebra.Ring.Parity
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.ByContra
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.SplitIfs
import Lean.Elab.Tactic.Omega

namespace CollatzConjecture
LEAN
    git -C "$formal_conjectures" show "$formal_pin:$formal_source" |
      awk '/^def collatzStep / {printing = 1} printing && /^\/--/ {exit} printing {print}'
    printf '\nend CollatzConjecture\n'
    for file in "$stage"/OMAReductions/"$namespace"_R3{,_H2_R1,_H2_R2}.lean \
      "$stage"/{DensityBridge,OddCount,ExactTargets}.lean; do
      printf '\n'
      sed '/^import /d; s/type_of% @CollatzConjecture\.collatz_conjecture/(∀ n : ℕ, n > 0 → ∃ m, collatzStep^[m] n = 1)/' "$file"
    done
  } > "$stage/SelectiveReplay.lean"
fi

cd -- "$formal_conjectures"
lake env bash -c '
  set -euo pipefail
  stage=$1
  export LEAN_PATH="$stage${LEAN_PATH:+:$LEAN_PATH}"
  cd -- "$stage"
  lean --version
  if [ -f SelectiveReplay.lean ]; then
    lean -j 2 -DElab.async=false -DwarningAsError=true SelectiveReplay.lean
    exit
  fi
  for module in DensityBridge OddCount OMAReductions/R_CollatzConjecture_collatz_conjecture_R3{,_H2_R1,_H2_R2}; do
    lean -j 2 -DElab.async=false -DwarningAsError=true -o "$module.olean" "$module.lean"
  done
  lean -j 2 -DElab.async=false -DwarningAsError=true ExactTargets.lean
' replay "$stage"
