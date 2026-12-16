# Tensor geometry roadmap and research release

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 15, 2026. OpenAI ChatGPT and Codex assisted with the original research drafting, Lean formalization, and this reconciliation.

The 64-item roadmap adds specific deliverables in finite Collatz dynamics, residue-affine maps, tensor geometry, and exact SAT representations. The audit records which earlier results cover each item, the arguments supplied in this revision, and the exact claims still open. The 59-map registry is an existing research catalogue. [LemmaPilot papers and research PRs](https://ilakk-manoharan.vercel.app/projects/lemmapilot) · [Original archive PR](https://github.com/ilakkmanoharan/LemmaPilot/pull/31)

## Version 1 papers

| Work | SciLayer | Zenodo |
| --- | --- | --- |
| Arithmetic Geometry of Collatz and Fifty-Nine Fractal-Inspired Dynamical Systems | [Article and PDF](https://sci-layer.vercel.app/articles/arithmetic-geometry-collatz-dynamics) | [10.5281/zenodo.25213063](https://doi.org/10.5281/zenodo.25213063) |
| Tensor Powers, Polynomial Energies and Descent Certificates for Residue-Affine Dynamics | [Article and PDF](https://sci-layer.vercel.app/articles/tensor-powers-polynomial-energies-descent) | [10.5281/zenodo.25213279](https://doi.org/10.5281/zenodo.25213279) |
| Adic Geometry and Least-Representative Growth in Collatz Survivor Trees | [Article and PDF](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) | [10.5281/zenodo.25213277](https://doi.org/10.5281/zenodo.25213277) |
| Exact Descent for Short Mixed Blocks of a Ternary Collatz-Type Map | [Article and PDF](https://sci-layer.vercel.app/articles/ternary-mixed-block-descent) | [10.5281/zenodo.25213506](https://zenodo.org/records/25213506) |
| Fractal Structure and Exceptional Trajectories in Residue-Affine Dynamical Systems | [Article and PDF](https://sci-layer.vercel.app/articles/fractal-structure-exceptional-trajectories) | [10.5281/zenodo.25213304](https://doi.org/10.5281/zenodo.25213304) |
| A Formal Certificate Architecture for Residue-Affine Descent | [Article and PDF](https://sci-layer.vercel.app/articles/formal-certificate-architecture-residue-affine-descent) | [10.5281/zenodo.25213317](https://doi.org/10.5281/zenodo.25213317) |
| Periodic Orbits and Dynamical Zeta Functions of Residue-Affine Maps | [Article and PDF](https://sci-layer.vercel.app/articles/periodic-orbits-residue-affine-zeta) | [10.5281/zenodo.25213328](https://doi.org/10.5281/zenodo.25213328) |

All seven SciLayer article and PDF endpoints responded successfully. Every production PDF SHA-256 matched the existing release digest. DataCite returned findable registrations with the specified author and ORCID for six records. The seventh record was verified directly on Zenodo, which displayed version 1, public access, the published PDF, and the correct DOI and ORCID. [SciLayer author profile](https://sci-layer.vercel.app/authors/0009-0008-8073-5416) · [Direct Zenodo ternary record](https://zenodo.org/records/25213506)

## Existing Lean evidence

- Eight foundational declarations in Lean 4.33.1 at Mathlib `0df444a360eaa60ab8c11dca51a86af692955474` cover natural-valued energy descent, target entry, affine composition and endpoint arithmetic, fixed returns, and nested-set minima. The ledger reports two declarations using `propext` alone and six using `propext`, `Classical.choice`, and `Quot.sound`. [Pinned source and axiom report](https://github.com/ilakkmanoharan/open-math-agents/tree/29474376dda155ded3d9245fa5822212b6aa12b6/research/tensor-geometry-descent-foundations)
- Five declarations in Lean 4.33.1 cover repeated-factor congruence under unit multipliers, with a supplied reference realizer for the equivalence. Each uses `propext`, `Classical.choice`, and `Quot.sound`. [Pinned source and axiom report](https://github.com/ilakkmanoharan/open-math-agents/tree/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal)
- Four ternary declarations in Lean 4.33.1 cover the bound and the sharp exception. A positive seed following three expanding steps and one contraction descends exactly when the seed differs from 4. The exception maps 4 to 5 and has no axiom dependencies. The remaining three declarations use `propext` and `Quot.sound`. [Pinned source and axiom report](https://github.com/ilakkmanoharan/open-math-agents/tree/fad0eccc952f774cc26771a02fefdf80b4068ceb/research/tensor-geometry-ternary-eeed)
- The new finite shortcut parity-word file checks the classical bijection, exact affine word laws, residue lifts, signed descent thresholds, and finite survivor-prefix inequalities. Codespaces checked 28 printed declarations with Lean 4.37.0 at Mathlib `6408e0d10833c16455b8e3be458cb490d255ff9a`. The report lists one axiom-free declaration and the exact subsets of `propext`, `Classical.choice`, and `Quot.sound` for the others. [LemmaPilot PR #38](https://github.com/ilakkmanoharan/LemmaPilot/pull/38) · [Public Left to Solve research-fork PR #15](https://github.com/ilakkmanoharan/open-math-agents/pull/15)

## Venue records

- The Left to Solve ternary target is an open proposal. The finite ternary paper and checked evidence support that proposal. The classical finite-survivor exhaustion PR has two open registered premises. [Ternary proposal #241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) · [Classical reduction #291754](https://github.com/lefttosolve2/open-math-agents/pull/291754)
- Tau Ceti's finite Collatz roadmap is open for review. Its roadmap prototypes elaborate and cite checked prior sources. Tau Ceti library intake depends on the approved roadmap. [Roadmap #6534](https://github.com/TauCetiProject/TauCetiRoadmap/pull/6534)
- Mathlib previously closed the related batch without merging. The related ports are archived with their pinned checks. Mathlib requires human-written issues, comments and substantive PR descriptions. Formal Conjectures follows the same AI conventions and asks for an issue before adding a new problem. The open Ternary Seven-Cycle Conjecture is a potential statement contribution with the original source in Section 5. [Mathlib policy](https://mathlib.org/contribute/index.html) · [Formal Conjectures policy](https://github.com/google-deepmind/formal-conjectures/blob/main/CONTRIBUTING.md) · [Original ternary conjecture](https://doi.org/10.5281/zenodo.25014267)
- Formal Papers 2026 already has a related SAT residual-compression submission with its own source and verification record. [Formal Papers #53](https://github.com/google-deepmind/formal-papers-2026/pull/53)
- The ternary mixed-block paper passed alphaXiv screening and is live on the AI Track. The author approved its submission agreement. [Published alphaXiv paper](https://www.alphaxiv.org/abs/2612.ternary-collatz-short-block-descent)
- The seven Version 1 papers await CCC catalogue intake. The site's similar-key warning was escalated with the complete DOI list. Catalogue listing, formalization audit and administrator acceptance are separate records. [CCC discussion #13](https://github.com/orgs/ccchallenge-org/discussions/13)
