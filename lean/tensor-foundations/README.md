# Residue-affine foundations for the tensor geometry roadmap

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

The 64-item roadmap includes formal results, written proofs, reductions, and open hypotheses. The three files in this package are checked components of that roadmap. Each file has an accompanying declaration-level axiom report and a [public source pin](source-provenance.json).

- `Descent` defines reusable descent and target-entry interfaces and proves affine identities and stabilization of least representatives. [Certificate architecture paper](https://sci-layer.vercel.app/articles/formal-certificate-architecture-residue-affine-descent) · [Left to Solve research-fork PR #8](https://github.com/ilakkmanoharan/open-math-agents/pull/8) · [LemmaPilot #32, restricted access](https://github.com/ilakkmanoharan/LemmaPilot/pull/32)
- `RepeatedResidue` proves residue agreement and exact recovery under unit multipliers and an explicit realizer premise. [Survivor tree paper](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) · [Left to Solve research-fork PR #7](https://github.com/ilakkmanoharan/open-math-agents/pull/7) · [LemmaPilot #29, restricted access](https://github.com/ilakkmanoharan/LemmaPilot/pull/29)
- `TernaryEEED` proves an exact finite three-expansion descent criterion and checks the exceptional seed 4. [Ternary paper](https://sci-layer.vercel.app/articles/ternary-mixed-block-descent) · [Left to Solve research-fork PR #6](https://github.com/ilakkmanoharan/open-math-agents/pull/6) · [Universal-entry proposal #241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) · [LemmaPilot #30, restricted access](https://github.com/ilakkmanoharan/LemmaPilot/pull/30)

Run `lake update` and `lake build` in GitHub Codespaces. The package pins Lean 4.33.1 and Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`.
