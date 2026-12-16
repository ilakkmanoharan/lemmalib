# Lean

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

Use one package at a time with its own Lean toolchain and dependency pin. Each package links the original paper or submission and describes the exact scope of its proofs. The measured [release replay](release-verification.md) reports which checks ran at this revision.

| Concept | Package | Evidence |
| --- | --- | --- |
| Collatz, analytic reductions | [Odd windows, harmonic criterion, and survivor exhaustion](collatz-analytic/) | [Analytic Collatz paper](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) |
| Collatz, finite itineraries | [Parity words](collatz-finite-parity/) | [Paper and Lean scope](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) |
| Collatz, synchronized seeds | [Exact stopping-time family](collatz-synchronized-quota/) | [Left to Solve companion PR](https://github.com/ilakkmanoharan/open-math-agents/pull/14) |
| Fractal arithmetic dynamics | [59-map finite formal evidence](collatz-fractal59/) | [Fractal-inspired cycle-entry paper](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) |
| Beal, local arithmetic | [Signature filters and Diophantine bridges](beal-local/) | [Local residue certificates](https://sci-layer.vercel.app/articles/beal-local-residue-certificates) |
| Beal, exact statement | [Normalization and conditional composition](beal-normalization/) | [Normalization and branch interfaces](https://sci-layer.vercel.app/articles/beal-normalization-and-branch-interfaces) |
| SAT and complexity | [Resolution replay and cache modules](sat-resolution-replay/) | [P versus NP research record](https://sci-layer.vercel.app/articles/lemmapilot-p-versus-np-research) |
| Lonely Runner | [Rational interval and grid certificates](lonely-runner/) | [Left to Solve #251064](https://github.com/lefttosolve2/open-math-agents/pull/251064) · [Tau Ceti #6543](https://github.com/TauCetiProject/TauCetiRoadmap/pull/6543) |
| Tensor geometry | [Descent and residue-affine foundations](tensor-foundations/) | [Arithmetic geometry paper](https://sci-layer.vercel.app/articles/arithmetic-geometry-collatz-dynamics) |
| Symbolic dynamics and stochastic processes | [Universe as Computation proof modules](universe-as-computation/) | [Symbolic Collatz PR #303804](https://github.com/lefttosolve2/open-math-agents/pull/303804) |
| Ternary dynamics | [Mixed-block descent](ternary-mixed-blocks/) | [Mixed-block paper](https://sci-layer.vercel.app/articles/ternary-mixed-block-descent) |

The [module inventory](modules.json) records implementation modules, import edges within each package, pinned toolchains, and indexed evidence files. The [package provenance](package-inventory.json) connects modules to their papers and submissions. The [SAT declaration ledger](sat-resolution-replay/declarations.json) provides exact theorem signatures and original kernel dependencies. The package audit scripts and original reports give declaration-level evidence for the other packages.

## Replay in GitHub Codespaces

For Collatz and Beal, browse the [modular catalogue](../reasoningtraces/modular/) and [the Codespaces replay record](modular-verification.md).


Open a Codespace on LemmaLib with [Lean and elan](https://lean-lang.org/install/) available. Run the relevant package command below inside its directory. Build logs and dependency caches belong in the Codespace. A clean replay can install more than one toolchain.

- Run `sh check.sh` in the SAT package for trust-zero replay and the kernel audit.
- Run `lake build` in the other packages. For a project with a Git dependency and no checked-in manifest, initialize the manifest with `lake update` using the exact Git revision in its Lake configuration.
- Open each package’s axiom report for its named declaration scopes. Citing a check means citing the specific declaration and source pin.

Archived Left to Solve and Mathlib source fragments retain their original names and checker or upstream pins. Their pinned manifests provide the context needed to replay them at the original venue. [Left to Solve archive](../left-to-solve/) · [Mathlib archive](../mathlib/) · [Proof-dependency maps](../reasoningtraces/)
