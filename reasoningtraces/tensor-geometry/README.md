# Tensor geometry and residue-affine dynamics

The 64-item roadmap records exact arithmetic, survival tensors, decompositions, valuation words, exceptional trajectories, and SAT interfaces. It gives each proposed step its own dependencies and distinguishes existing formal results, written arguments, and open obligations. [Roadmap and sources](../../research/tensor-geometry-roadmap/2026-12-15/) · [LemmaLib PR #1](https://github.com/ilakkmanoharan/lemmalib/pull/1) · [Related papers](../../papers/)

```mermaid
flowchart LR
  A["Exact residue-word realization"] --> B["Affine composition and endpoint tests"]
  B --> C["Finite descent certificates"]
  B --> D["Periodic orbit equations"]
  A --> E["Nested survivor cylinders"]
  E --> F["Infinite survivor branches (open exclusions)"]
  C --> G["Universal descent cover (open)"]
  H["Exact survival and residual tensors"] --> I["Rank, width, and SAT interfaces"]
```

These arrows describe the roadmap’s prerequisite families. The [roadmap audit](../../research/tensor-geometry-roadmap/2026-12-15/research/roadmap-audit.md) gives the exact 64 item identifiers, prerequisites, and evidence. A tensor encoding preserves the specified finite combinatorial data. A universal descent conclusion requires coverage of all eligible starts.

- [Finite parity words](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) · [Formal Papers PR #57](https://github.com/google-deepmind/formal-papers-2026/pull/57)
- [Arithmetic geometry](https://sci-layer.vercel.app/articles/arithmetic-geometry-collatz-dynamics) · [Left to Solve companion PR #8](https://github.com/ilakkmanoharan/open-math-agents/pull/8)
- [Ternary mixed-block descent](https://sci-layer.vercel.app/articles/ternary-mixed-block-descent) · [Left to Solve companion PR #6](https://github.com/ilakkmanoharan/open-math-agents/pull/6) · [Formal Papers PR #56](https://github.com/google-deepmind/formal-papers-2026/pull/56)
