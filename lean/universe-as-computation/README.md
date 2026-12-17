# Finite systems and symbolic dynamics

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

This package collects five formal developments from *The Universe as Computation*. Each has a separate public research PR and a declaration-level axiom report. The imported `ParityWord` source has the exact companion pin used in the original replay of symbolic Collatz. [Pinned file provenance](source-provenance.json)

[Browse the individual candidate records](../../reasoningtraces/universe-as-computation/).

| Module | Checked contribution | Research PRs |
| --- | --- | --- |
| `ApproximateClosure` | Finite total-variation error bounds under an explicit projected-row defect, with a separate bound under contraction | [Left to Solve research-fork #16](https://github.com/ilakkmanoharan/open-math-agents/pull/16), [LemmaPilot #39, restricted access](https://github.com/ilakkmanoharan/LemmaPilot/pull/39) |
| `ExactClosure` | A probability-mass-function formulation of strong lumpability with exact evolution at every horizon | [Left to Solve research-fork #17](https://github.com/ilakkmanoharan/open-math-agents/pull/17), [LemmaPilot #40, restricted access](https://github.com/ilakkmanoharan/LemmaPilot/pull/40) |
| `SphericalGravity` | Spherical Newtonian model identities and finite bounds for Earth-to-Mars ratios using tabulated inputs | [Left to Solve research-fork #18](https://github.com/ilakkmanoharan/open-math-agents/pull/18), [LemmaPilot #42, restricted access](https://github.com/ilakkmanoharan/LemmaPilot/pull/42) |
| `ToyDiffusion` | Exact rational existence, uniqueness, and threshold labels for the specified 80-site boundary problem | [Left to Solve research-fork #19](https://github.com/ilakkmanoharan/open-math-agents/pull/19), [LemmaPilot #43, restricted access](https://github.com/ilakkmanoharan/LemmaPilot/pull/43) |
| `SymbolicCollatz` | Finite parity precision, an obstruction to a fixed power-of-two quotient, and a conditional descent-to-entry specialization | [Left to Solve #303804](https://github.com/lefttosolve2/open-math-agents/pull/303804), [LemmaPilot #41, restricted access](https://github.com/ilakkmanoharan/LemmaPilot/pull/41) |

Run `lake update` and `lake build` in GitHub Codespaces. The package uses Lean 4.33.1 and inherits the exact Mathlib pin from the sibling tensor foundations package. `SymbolicCollatz` imports the reusable descent theorem and the finite parity coding module. [Finite parity paper](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) · [Tensor foundation paper](https://sci-layer.vercel.app/articles/formal-certificate-architecture-residue-affine-descent)
