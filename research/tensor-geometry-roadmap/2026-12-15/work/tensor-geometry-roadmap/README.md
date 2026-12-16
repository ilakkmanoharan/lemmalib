# Tensor geometry and arithmetic dynamics

December 14, 2026. Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA. [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416).

The [shared research conversation](https://chatgpt.com/share/6b205b03-9194-83e9-a2cf-4e2dda1b088e) supplied an informal roadmap and illustrative Lean signatures. It reported no new Lean runs. The current release develops the seven proposed research themes. Review the companion kernel report for the exact scope of any new Lean verification.

## Reductions

| Roadmap item | Precise scope |
| --- | --- |
| TG-R01 · Universal cycle entry to eventual descent | Paper 1 gives the exact equivalence for positive starts and any target set. |
| TG-R02 · Integer dynamics to affine matrix dynamics | Paper 1 gives the homogeneous-coordinate identity and its domain of validity. |
| TG-R03 · Trajectories to matrix products | Papers 1 and 7 prove the ordered coefficient recurrence for a realized word. |
| TG-R04 · Matrix dynamics to tensor dynamics | Paper 2 proves the tensor identity and identifies its polynomial coordinates. |
| TG-R05 · Universal convergence to energy descent | Paper 2 proves sufficiency for a well-founded energy and a one-step obstruction. Constructing a covering energy remains open. |
| TG-R06 · Infinite trajectories to nested residue classes | Papers 3 and 6 give exact refinement for unit and nonunit multipliers, with different admissibility conditions. |
| TG-R07 · Fixed positive starting number to representative stabilization | Paper 3 proves bounded minima stabilize exactly when there is one common positive seed. |
| TG-R08 · Descent to an exact arithmetic inequality | Papers 1 and 6 give signed endpoint tests and class-level soundness. |
| TG-R09 · Expansion and contraction to density constraints | Papers 1 and 5 distinguish leading slope, additive offsets, and counting bounds. |
| TG-R10 · Individual steps to variable-length blocks | Paper 4 classifies blocks ending at the first contraction for the ternary map. Orbit-wide block coverage remains open. |
| TG-R11 · Infinite survivors to arithmetic impossibility | Papers 3 and 5 give equivalent or necessary survivor conditions. Global exclusion remains open. |
| TG-R12 · Universal cycle entry | Universal entry remains open for classical Collatz and for the unresolved catalogue targets. Finite certificates apply only on their stated domains. |

## Hypotheses

| Roadmap item | Precise scope |
| --- | --- |
| TG-H01 · Unbounded least representative hypothesis | Paper 3 proves the equivalence to universal target entry when survivors include both no descent and target avoidance. Open for the named conjectures. |
| TG-H02 · Aperiodic mixed-string exclusion hypothesis | Paper 3 separates eventual periodicity from aperiodic survivors. Excluding aperiodic paths remains open. |
| TG-H03 · Expansion compensation hypothesis | Paper 4 shows what a single complete ternary block can do. Compensation across later blocks remains open. |
| TG-H04 · Variable-length geometric energy hypothesis | Paper 2 gives a soundness theorem and rules out one-step nonincrease in a broad growth class. An explicit covering energy remains open. |
| TG-H05 · Arithmetic obstruction to infinite expansion | The pure all-odd binary itinerary has adic seed −1. The positive-integer problem for ternary all-expanding itineraries and the mixed families remains open. |
| TG-H06 · Competing-cycle exclusion hypothesis | Paper 7 gives exact tests at a fixed period, including degenerate branches. Unbounded exclusion remains open. |
| TG-H07 · Common descent framework hypothesis | Papers 1 and 6 give the abstract framework. Coverage needs an independent proof for each system. |
| TG-H08 · Higher-order tensor features can produce useful polynomial descent certificates | Paper 2 gives a polynomial transition and search family. An explicit new covering certificate remains open. |
| TG-H09 · Combined real and adic measurements can constrain exceptional trajectories | Papers 3 and 5 give partial necessary conditions. Exclusion of ordinary exceptional seeds remains open. |
| TG-H10 · Repeated residue patterns impose lower bounds on admissible starting integers | Paper 3 proves general repeated-factor congruence recovery under unit multipliers. Unbounded growth of minima requires a separate argument. |
| TG-H11 · Fractal dimensions of survivor sets provide useful quantitative restrictions | Paper 5 gives weighted upper bounds and an exact subfamily dimension. Their arithmetic consequences are open. |
| TG-H12 · Transfer operators can establish rigorous bounds on exceptional residue distributions | Exploratory. The source supplies no operator, exact bound, or proof. |
| TG-H13 · Dynamical zeta functions can encode and help classify competing periodic orbits | Paper 7 gives fixed-point counts and sufficient conditions for a zeta function. Classifying all competing cycles remains open. |
| TG-H14 · Invariant regions can compress infinitely many descent certificates into finitely described families | Exploratory. A suitable invariant region and complete certificate remain open. |
| TG-H15 · A shared arithmetic invariant exists for a substantial subset of the 59 conjectures | Exploratory. The source supplies no exact candidate invariant or list of applicable maps. |

## Supporting lemma targets

The paper numbers point to the relevant treatment. A row can point to a definition, proof, illustration, or remaining frontier. Read the manuscript and kernel ledger for the exact scope.

| ID | Source lemma target | Paper | Scope if especially limited |
| --- | --- | --- | --- |
| TG-L01 | Homogeneous coordinate representation | 1 |  |
| TG-L02 | Affine matrix composition | 1 |  |
| TG-L03 | Exact numerator recurrence | 1 |  |
| TG-L04 | Exact denominator recurrence | 1 |  |
| TG-L05 | Exact additive correction recurrence | 1 |  |
| TG-L06 | Tensor-product transformation identity | 2 |  |
| TG-L07 | Polynomial feature transformation | 2 |  |
| TG-L08 | Well-founded energy descent | 2 |  |
| TG-L09 | Strong-induction cycle-entry theorem | 1 |  |
| TG-L10 | Target-cycle closure | 4, 7 |  |
| TG-L11 | Residue refinement | 3, 6 |  |
| TG-L12 | Unique residue class for coprime branch coefficients | 3 |  |
| TG-L13 | General congruence compatibility | 6 |  |
| TG-L14 | Least positive representative monotonicity | 3 |  |
| TG-L15 | Stabilization equivalence | 3 |  |
| TG-L16 | Unbounded representatives exclude fixed positive starts | 3 |  |
| TG-L17 | Nested residue intersection | 3 |  |
| TG-L18 | Incompatible residue elimination | 3, 6 |  |
| TG-L19 | Exact affine descent inequality | 1 |  |
| TG-L20 | Whole-class descent certificate soundness | 1, 6 |  |
| TG-L21 | Shortcut and ordinary convergence equivalence | 2 | Standard grouping of ordinary steps into shortcut steps. No new formal declaration claimed here. |
| TG-L22 | Odd-run identity | 2 |  |
| TG-L23 | Exact parity-word formula | 1 |  |
| TG-L24 | Critical expansion density | 1, 5 |  |
| TG-L25 | Arbitrarily long expanding prefixes | 2 |  |
| TG-L26 | Fixed finite quadratic one-step descent obstruction | 2 |  |
| TG-L27 | Pure infinite odd-string exclusion | 3 | Pure odd path has seed −1 in the adic completion. The mixed case remains open. |
| TG-L28 | Repeated parity-block constraints | 3 |  |
| TG-L29 | Periodic-word cycle equation | 7 |  |
| TG-L30 | Variable-length descent certificate soundness | 1, 6 |  |
| TG-L31 | Exact seven-cycle verification | 4, 7 |  |
| TG-L32 | Ternary matrix representation | 1, 4 |  |
| TG-L33 | Expansion density threshold of approximately 79.248% | 1, 5 |  |
| TG-L34 | Single expansion followed by contraction | 4 |  |
| TG-L35 | Two expansions followed by contraction | 4 |  |
| TG-L36 | Three expansions followed by contraction | 4 |  |
| TG-L37 | All eight mixed three-expansion patterns | 4 |  |
| TG-L38 | Four-expansion block obstruction | 4 |  |
| TG-L39 | Arbitrary expansion-run bounds | 4 |  |
| TG-L40 | Ternary least-representative refinement | 3, 4 |  |
| TG-L41 | General periodic-orbit integrality criterion | 7 |  |
| TG-L42 | Non-coprime branch congruence refinement | 6 |  |
| TG-L43 | General block-return theorem | 4, 6 | Exact finite-block results only. Orbit-wide recurrence remains open. |
| TG-L44 | Arithmetic certificate composition | 1, 6 |  |
| TG-L45 | Recursive survivor-tree pruning soundness | 6 | Written induction for sound pruning under complete finite coverage. |
| TG-L46 | Adic branch representation | 3, 5 |  |
| TG-L47 | Sufficient conditions for global descent | 1, 2, 6 | Sufficient conditions are conditional. No new universal coverage claimed. |
| TG-L48 | General polynomial energy certificate soundness | 2 |  |
| TG-L49 | Cross-map theorem specialization | 1, 4 | The paper framework is parametric. A fresh machine replay of all 60 specializations is outside this release. |
| TG-L50 | Universal cycle-entry theorem conditional on survivor exclusion | 3 | The survivor-exclusion premise remains open for the named unresolved maps. |

## Manuscripts

- Paper 1 [Residue affine geometry](papers/01-residue-affine-geometry.tex)
- Paper 2 [Tensor energies](papers/02-tensor-energies.tex)
- Paper 3 [Adic survivors](papers/03-adic-survivors.tex)
- Paper 4 [Ternary mixed strings](papers/04-ternary-mixed-strings.tex)
- Paper 5 [Fractal exceptions](papers/05-fractal-exceptions.tex)
- Paper 6 [Formal certificate architecture](papers/06-formal-certificate-architecture.tex)
- Paper 7 [Periodic orbits](papers/07-periodic-orbits.tex)

## Verification and venues

The programme treats a paper proof, a Lean declaration, checker acceptance, preprint release, and CCC auditing as distinct events. A public paper or research pull request supplies evidence for the exact claim it states. Positive-integer survivor exclusion, universal convergence, and undischarged catalogue hypotheses remain open.

Lean 4.33.1 in GitHub Codespaces checked 17 reported declarations in three source files. The sharp ternary theorem and exceptional seed are in [public research-fork PR #6](https://github.com/ilakkmanoharan/open-math-agents/pull/6) and [LemmaPilot #30](https://github.com/ilakkmanoharan/LemmaPilot/pull/30). The unit-multiplier repeated-factor equivalence with a known realizer is in [research-fork PR #7](https://github.com/ilakkmanoharan/open-math-agents/pull/7) and [LemmaPilot #29](https://github.com/ilakkmanoharan/LemmaPilot/pull/29). The eight generic foundational declarations are in [research-fork PR #8](https://github.com/ilakkmanoharan/open-math-agents/pull/8) and [LemmaPilot #32](https://github.com/ilakkmanoharan/LemmaPilot/pull/32). The repository branches provide the exact submissions and `#print axioms` reports. The public fork PRs are supporting research. The upstream ternary target remains a [proposal](https://github.com/lefttosolve2/open-math-agents/pull/241198).

The [SciLayer author page](https://sci-layer.vercel.app/authors/0009-0008-8073-5416) and the [public LemmaPilot catalogue](https://ilakk-manoharan.vercel.app/projects/lemmapilot#papers) list all seven verified preprints. [Production verification](production-verification.json) records each public PDF and its SHA-256 checksum. [Verified release links](verified-release-links.json) records all seven public Zenodo version DOIs and the public evidence links. [Private archive PR #31](https://github.com/ilakkmanoharan/LemmaPilot/pull/31) carries the research package, DOI mapping and formal companions. The [backup workflow](https://github.com/ilakkmanoharan/LemmaPilot/actions/runs/49405418467) mirrored its final update, and all 52 source refs matched.

CCC's Add Paper form returned a similar-key warning even with the correct year and a verified DOI. An exact-title and URL review of the live catalogue found no match for the seven papers. On December 14, 2026, Ilakkuvaselvi Manoharan requested unique keys or a supported submission path in [CCC discussion #13](https://github.com/orgs/ccchallenge-org/discussions/13), including all seven DOI records. Catalogue listing and formalization auditing remain pending. The current bibliography is available as [seven BibTeX records](ccc-bibliography.bib).

The alphaXiv publication form returned the existing draft of *Finite Wave Damping and Parity Certificates for Collatz*. The seven manuscripts in this release are awaiting alphaXiv submission. The designated Google Drive research archive was inaccessible to the connected account.

OpenAI ChatGPT and Codex assisted with drafting and formalization.
