# Reproduce the modular release

Run the checks in GitHub Codespaces at the published LemmaLib revision. The [verification page](../modular-verification.md) lists the checked packages, toolchains, and declaration receipts. The [catalogue](../../reasoningtraces/modular/) provides current import paths and pinned original sources.

1. Run `lake build` in `lean/collatz-analytic`, `lean/collatz-fractal59`, `lean/collatz-synchronized-quota`, and `lean/collatz-archive-components`. Use each package’s own dependency lock.
2. Build the finite-parity and ternary packages with their Lean 4.36.0 pin. `replay_modules.py` also checks those module closures from source at trust zero with the compatible compiled dependency path from `lake env printenv LEAN_PATH`. The pinned Mathlib revision is `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`.
3. Run `verify_collatz.py` with the source map, `Audit.lean`, and the build directories. It reads the exact original Collatz sources from the [baseline commit](https://github.com/ilakkmanoharan/lemmalib/tree/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a).
4. Run the [Beal exact replay](../beal-components/README.md) against its pinned Formal Conjectures checkout. Pass `--baseline-root` to compare the retained original Beal signatures.
5. For the additional Collatz archive families, run `split_archive.py --baseline-only` with `Audit.lean` in the scratch directory. Replay each emitted `Original.lean` under the archive package’s pinned environment with `LEMMALIB_AUDIT_NAMES` set to that family’s `names` file. Save its output as `baseline.log` next to the input. After the modular package builds, `verify_archive.py` compares those logs with the current declarations.

The catalogue generator links the supplied audit files to declaration, publication, and PR records. `assemble_release.py --include-archive` repeats the index and dependency checks using the regenerated reports.
