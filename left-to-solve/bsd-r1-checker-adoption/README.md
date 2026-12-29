# Strong BSD reduction and checker pin repair

**Ilakkuvaselvi Manoharan**, Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416).

Status observed December 29, 2026. Left to Solve uses Formal Conjectures `9097e2f90e66d2f6244209cb1c07f7120d17ec53` with Lean 4.33.1 and Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`. The checker rejected the draft reduction for the `sorryAx` dependency inherited through `bsdQuotient`. The upstream repair made the Mordell–Weil finite-generation instance explicit. Its isolated backport has historical Lean evidence. [Catalogue](https://github.com/lefttosolve2/open-math-agents/blob/main/data/catalog.json) · [Checker log](https://github.com/lefttosolve2/open-math-agents/actions/runs/51606076976/job/159506389577) · [Upstream repair](https://github.com/google-deepmind/formal-conjectures/pull/10342) · [Backport audit](https://github.com/lefttosolve2/open-math-agents/pull/289820#issuecomment-7900476087).

## Reduction #274551

| Version | Parent | Evidence and status |
| --- | --- | --- |
| [v1](274551/v1/research.md) | | Original reduction and PR description. |
| [v2](274551/v2/research.md) | v1 | Current draft. The branch synchronized with main and kept the identical Lean blob. The official old-pin run rejected `sorryAx`. |

H1 supplies weak BSD, H2 makes each positive Sha torsion layer finite, H3 supplies a common positive annihilator, and H4 gives the leading coefficient identity. The reduction proves the implication and the four arithmetic hypotheses remain open here. [Reduction](https://github.com/lefttosolve2/open-math-agents/pull/274551) · [SciLayer paper](https://sci-layer.vercel.app/articles/formal-reductions-strong-bsd-lean).

## Checker pin audit #289820

| Version | Parent | Change |
| --- | --- | --- |
| [v1](289820/v1/research.md) | | Initial audit script. |
| [v2](289820/v2/research.md) | v1 | Set explicit universe levels in the number-field audit after Lean reported unsolved universe metavariables. |
| [v3](289820/v3/research.md) | v2 | Synced with upstream main. The audit script kept the same blob. |
| [v4](289820/v4/research.md) | v3 | Added the portable backport patch. |
| [v5](289820/v5/research.md) | v4 | Added provenance and adoption instructions. Current draft and passing repository test workflow. |

The audit and backport are available for maintainer review. The official checker fetches its pin from the upstream Formal Conjectures remote. A pin change requires a compatible approved revision, matching catalogue and packed sources, and a clean replay of the exact reduction. [Pin audit draft](https://github.com/lefttosolve2/open-math-agents/pull/289820) · [Issue 13620](https://github.com/lefttosolve2/open-math-agents/issues/13620) · [Maintainer follow-up](https://github.com/lefttosolve2/open-math-agents/pull/289820#issuecomment-8178116583).

The public record links each submitted revision to its exact Git commit and verification evidence. Both Left to Solve PRs are open drafts.
