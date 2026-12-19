# Mathlib Codespace export

GitHub exported the checked-out branch of Mathlib research submissions on Dec. 19, 2026. The original ref is https://github.com/ilakkmanoharan/mathlib4/tree/codespace-mathlib-research-submissions-p75r96jxxg4c9pw6.

The verified incremental bundle preserves the 11 commits after prerequisite Mathlib commit `28abb374316851c5ad0d846fde4dd78a8d818faf`. The exported tip is `bbe0293c6cf7eabb60e77dc00eca90bfa2983483`. The SHA-256 of mathlib.bundle is `7cbffaa579087c71b47e9afff1124395a15cfe84e229719ea16d78ce18c6d84b`.

In a Mathlib clone containing that prerequisite, run `git bundle verify /path/to/mathlib.bundle` and then `git fetch /path/to/mathlib.bundle refs/heads/codespace-preserved:refs/heads/recovered-mathlib-codespace`. If the prerequisite is missing, fetch Mathlib history containing it first. This does not include unexported local branches or files outside GitHub’s export.
