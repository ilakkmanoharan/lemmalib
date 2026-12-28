# Two exact finite reductions for the Collatz common-target program (R3.H1)

Ilakkuvaselvi Manoharan · Independent Researcher · ORCID 0009-0008-8073-5416 · 2026-12-27 · archival companion v1. AI-assisted development and drafting. Historical evidence only unless expressly marked fresh; independent review pending.

## Abstract
We isolate the dyadic parity-lane count and harmonic coalescence refinement from the registered R3.H1 program. Both reductions preserve open analytic obligations; neither establishes the Collatz conjecture. The following results and proof arguments follow the historical source, with the original provenance retained.

## 1 Research question, definitions and proof objectives
Given the ordinary Collatz map and the basin B of 1, can exact finite orbit identities reduce the number of analytic density and harmonic estimates required by the common-target program?

The registered `R3.H1` asks for every positive integer `d` and cutoff `N` for some `X ≥ N` and positive common target `a` such that fewer than `X/d` starts below `X` miss `a` under the ordinary Collatz map. The target may depend on the cutoff and the accuracy parameter. The source excludes 0 as a target. Under the published predecessor-density result used in R3.H2, the common-target hypothesis is equivalent to the original Collatz conjecture. Both remain open. [Registered R3.H1](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H1) · [Earlier checked equivalence](https://github.com/lefttosolve2/open-math-agents/pull/304717)


## 2 Dyadic lane reduction

The registered target `R3.H1.R1.H2.R1.H2` counts bad indices `25000 ≤ k < 2^K` for the seed `3k+2`. A seed is bad if no ordinary iterate reaches 1. The parent requires `4d` times this count to be at most `2^K` for every sufficiently large `K`, for each positive `d`.

- **H1** asks for eventual vanishing dyadic bad density for the lane `3m+1` with `m<2^K`.
- **H2** asks for the same estimate in the lane `6m+5`.

For an even index `k=2m`, the seed `6m+2` reaches `3m+1` by one halving. For an odd index `k=2m+1`, the seed is `6m+5`. Each bad index lies in the image of one of the two bad-lane sets. Applying each lane bound at `8d` gives the registered `4d` bound for the union. The new split follows the parity of the index. The existing R1 uses affine normalization and a dyadic residue assumption. [Registered target](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H1.R1.H2.R1.H2) · [Earlier affine reduction #276389](https://github.com/lefttosolve2/open-math-agents/pull/276389) · [Pending exact affine leaf proof #287314](https://github.com/lefttosolve2/open-math-agents/pull/287314)


## 3 Harmonic mismatch reduction

Write `B(n)` for the proposition that an ordinary iterate of `n` reaches 1. The registered target `R3.H1.R3.H2.R2.H2` bounds the harmonic sum of positive indices `n` in nine residue classes modulo 16 where `B(n) ↔ B(n+1)` and `B(n) ↔ B(3n+2)` fails. The summand is `1/(n+1)`.

The following finite identities remove four lifts modulo 64.

| Form of n | First orbit | Other orbit | Common endpoint |
| --- | --- | --- | --- |
| `32q+7` | 8 steps from `n` | 7 steps from `3n+2` | `162q+40` |
| `64q+24` | 8 steps from `n+1` | 7 steps from `3n+2` | `54q+22` |
| `64q+47` | 10 steps from `n` | 9 steps from `3n+2` | `486q+364` |

The first identity removes both 7 and 39 modulo 64. In the 24 class, the mismatch predicate already equates basin membership at `n` and `n+1`. Orbit joining then gives the required equality with membership at `3n+2`. Hence the excluded classes make zero contribution. The new H1 and H2 bound the remaining even and odd summands, respectively. Their bounds add to a bound for the exact target. This refinement uses finite orbit equalities. The pending #276560 uses harmonic pair-loss bounds on adjacent successful starts. [Registered target](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H1.R3.H2.R2.H2) · [Existing pair-loss proposal #276560](https://github.com/lefttosolve2/open-math-agents/pull/276560)


## 4 Evidence, prior work and reproduction
[Canonical technical note](https://github.com/ilakkmanoharan/lemmalib/blob/dcd781eecf0dfc23e5ab569e0136374bc0115cd8/research/collatz-r3h1-splits/README.md). Historical source:
- https://github.com/ilakkmanoharan/lemmalib/blob/dcd781eecf0dfc23e5ab569e0136374bc0115cd8/research/collatz-r3h1-splits/mixed/CollatzConjecture.collatz_conjecture.R3.H1.R3.H2.R2.H2.R2.lean
- https://github.com/ilakkmanoharan/lemmalib/blob/dcd781eecf0dfc23e5ab569e0136374bc0115cd8/research/collatz-r3h1-splits/parity/CollatzConjecture.collatz_conjecture.R3.H1.R1.H2.R1.H2.R2.lean
- https://github.com/ilakkmanoharan/lemmalib/blob/dcd781eecf0dfc23e5ab569e0136374bc0115cd8/research/collatz-r3h1-splits/AXIOMS.txt
The exact parent statements and Lean 4.33.1 toolchain are pinned in the original audit. Reproduce using the documented verify.sh invocation. No new run was made. The two analytic lane hypotheses and two residual harmonic hypotheses remain open. This companion is an archive of one existing research lineage, not an additional independent discovery or a duplicate DOI deposit.
