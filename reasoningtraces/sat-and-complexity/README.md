# SAT and complexity

The modular replay records exact resolution, caching, checker interfaces, and finite graph encodings. Its conditional results state the relevant solver, proof-system, width, or cost assumptions explicitly. The P versus NP target remains open.

```mermaid
flowchart LR
  A["Resolution and clause semantics"] --> B["Replay and cache soundness"]
  C["Variable renaming and boundary states"] --> B
  C --> D["Tseitin component interfaces"]
  D --> E["Alignment, fibers, and width bounds"]
  B --> F["Checker and cost interfaces"]
  E --> F
  F -. "requires additional global hypotheses" .-> G["Complexity targets (open)"]
```

See the [explicit SAT hypotheses](hypotheses.md) for the premises used in individual reductions. The arrows summarize concept families. The pinned SAT module imports and declaration evidence give finer replay dependencies. [Lean package index](../../lean/) · [Research paper](https://sci-layer.vercel.app/articles/lemmapilot-p-versus-np-research) · [Left to Solve #251062](https://github.com/lefttosolve2/open-math-agents/pull/251062) · [Companion PR #1](https://github.com/ilakkmanoharan/open-math-agents/pull/1) · [LemmaPilot #2](https://github.com/ilakkmanoharan/LemmaPilot/pull/2)
