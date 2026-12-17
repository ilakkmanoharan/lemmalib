#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 3 ]; then
  printf '%s\n' 'Usage: bash verify.sh PINNED_SOURCES MATHLIB_PROJECT CANDIDATE' >&2
  exit 2
fi
sources=$1
project=$2
candidate=$3
mathlib_pin=0df444a360eaa60ab8c11dca51a86af692955474
test "$(git -C "$project/.lake/packages/mathlib" rev-parse HEAD)" = "$mathlib_pin"
stage=$(mktemp -d)
trap 'rm -rf -- "$stage"' EXIT

{
  cat <<'LEAN'
import Mathlib.Algebra.Ring.Parity
import Mathlib.Data.Finset.Card
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.Ring
import Lean.Elab.Tactic.Omega
LEAN
  case "$candidate" in
    *H1.R3.H2.R2.H2.R2.H[12].R1.lean)
      cat <<'LEAN'
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Positivity
LEAN
      ;;
  esac
  printf '\nnamespace CollatzConjecture\n'
  awk '/^def collatzStep / {printing=1} printing && /^\/--/ {exit} printing {print}' "$sources/FormalCollatz.lean"
  printf '\nend CollatzConjecture\n'
  case "$candidate" in
    *H1.R1.H2.R1.H2.R2.H[12].R1.lean)
      printf '\nnamespace OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R1_H2_R1_H2_R2\nopen CollatzConjecture Classical\n'
      awk '/^def H1 : Prop :=/ {printing=1} printing && /^theorem main/ {exit} printing {print}' "$sources/ParentParity.lean"
      printf '\nend OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R1_H2_R1_H2_R2\n'
      ;;
    *H1.R3.H2.R2.H2.R2.H[12].R1.lean)
      printf '\nnamespace OMA.R_CollatzConjecture_collatz_conjecture_R3\nopen CollatzConjecture\n'
      awk '/^lemma reaches_one_after_step / {printing=1} printing && /^lemma exists_odd_iterate / {exit} printing {print}' "$sources/R3.lean"
      printf '\nend OMA.R_CollatzConjecture_collatz_conjecture_R3\n'
      printf '\nnamespace OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3\nopen CollatzConjecture Classical\n'
      awk '/^lemma basin_step_iff / {printing=1} printing && /^theorem main/ {exit} printing {print}' "$sources/BasinPrerequisite.lean"
      printf '\nend OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3\n'
      printf '\nnamespace OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2\nopen CollatzConjecture Classical\nopen scoped BigOperators\n'
      awk '/^lemma reaches_one_iff_of_coalesce / {printing=1} printing && /^lemma collatzStep_zero / {exit} printing {print}' "$sources/MixedPrerequisite.lean"
      awk '/^def H2 : Prop :=/ {printing=1} printing && /^theorem main/ {exit} printing {print}' "$sources/MixedPrerequisite.lean"
      printf '\nend OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R3_H2_R2\n'
      sed '/^import /d' "$sources/ParentMixed.lean"
      ;;
    *)
      printf 'Unsupported follow-up file: %s\n' "$candidate" >&2
      exit 2
      ;;
  esac
  sed '/^import /d' "$candidate"
  namespace=$(awk '/^namespace / {print $2; exit}' "$candidate")
  printf '\n#print axioms %s.main\n' "$namespace"
  awk -v namespace="$namespace" '
    /^lemma (even_index_lands|odd_index_lands|return_mod_four_one|return_mod_sixteen_twelve|return_mod_thirty_two_three|bad_count_recurrence|sum_by_blocks_of_eight) / {
      printf "#print axioms %s.%s\n", namespace, $2
    }' "$candidate"
} > "$stage/Replay.lean"

export LEAN_PATH="$project/.lake/build/lib/lean"
for package in "$project"/.lake/packages/*; do
  if [ -d "$package/.lake/build/lib/lean" ]; then
    LEAN_PATH="$LEAN_PATH:$package/.lake/build/lib/lean"
  fi
done
lean="$HOME/.elan/toolchains/leanprover--lean4---v4.33.1/bin/lean"
"$lean" --version
"$lean" -j 1 -DElab.async=false -DautoImplicit=false -DrelaxedAutoImplicit=false -DwarningAsError=true "$stage/Replay.lean"
