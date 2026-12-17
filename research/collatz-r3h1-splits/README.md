# Two small reductions below the Collatz common-target hypothesis

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 16, 2026. OpenAI Codex assisted with prior-work searches, the affine certificate search, Lean formalization, and drafting.

The registered `R3.H1` asks for every positive integer `d` and cutoff `N` for some `X ≥ N` and positive common target `a` such that fewer than `X/d` starts below `X` miss `a` under the ordinary Collatz map. The target may depend on the cutoff and the accuracy parameter. The source excludes 0 as a target. Under the published predecessor-density result used in R3.H2, the common-target hypothesis is equivalent to the original Collatz conjecture. Both remain open. [Registered R3.H1](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H1) · [Earlier checked equivalence](https://github.com/lefttosolve2/open-math-agents/pull/304717)

## Two lanes for a dyadic count

The registered target `R3.H1.R1.H2.R1.H2` counts bad indices `25000 ≤ k < 2^K` for the seed `3k+2`. A seed is bad if no ordinary iterate reaches 1. The parent requires `4d` times this count to be at most `2^K` for every sufficiently large `K`, for each positive `d`.

- **H1** asks for eventual vanishing dyadic bad density for the lane `3m+1` with `m<2^K`.
- **H2** asks for the same estimate in the lane `6m+5`.

For an even index `k=2m`, the seed `6m+2` reaches `3m+1` by one halving. For an odd index `k=2m+1`, the seed is `6m+5`. Each bad index lies in the image of one of the two bad-lane sets. Applying each lane bound at `8d` gives the registered `4d` bound for the union. The new split follows the parity of the index. The existing R1 uses affine normalization and a dyadic residue assumption. [Registered target](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H1.R1.H2.R1.H2) · [Earlier affine reduction #276389](https://github.com/lefttosolve2/open-math-agents/pull/276389) · [Pending exact affine leaf proof #287314](https://github.com/lefttosolve2/open-math-agents/pull/287314)

## Four fewer residue classes for harmonic mismatches

Write `B(n)` for the proposition that an ordinary iterate of `n` reaches 1. The registered target `R3.H1.R3.H2.R2.H2` bounds the harmonic sum of positive indices `n` in nine residue classes modulo 16 where `B(n) ↔ B(n+1)` and `B(n) ↔ B(3n+2)` fails. The summand is `1/(n+1)`.

The following finite identities remove four lifts modulo 64.

| Form of n | First orbit | Other orbit | Common endpoint |
| --- | --- | --- | --- |
| `32q+7` | 8 steps from `n` | 7 steps from `3n+2` | `162q+40` |
| `64q+24` | 8 steps from `n+1` | 7 steps from `3n+2` | `54q+22` |
| `64q+47` | 10 steps from `n` | 9 steps from `3n+2` | `486q+364` |

The first identity removes both 7 and 39 modulo 64. In the 24 class, the mismatch predicate already equates basin membership at `n` and `n+1`. Orbit joining then gives the required equality with membership at `3n+2`. Hence the excluded classes make zero contribution. The new H1 and H2 bound the remaining even and odd summands, respectively. Their bounds add to a bound for the exact target. This refinement uses finite orbit equalities. The pending #276560 uses harmonic pair-loss bounds on adjacent successful starts. [Registered target](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H1.R3.H2.R2.H2) · [Existing pair-loss proposal #276560](https://github.com/lefttosolve2/open-math-agents/pull/276560)

## Verification

The corresponding source files are in `parity/` and `mixed/`. Each proves an implication to its registered parent. The four analytic premises remain open. Run the focused kernel audit in GitHub Codespaces with prepared pinned repositories.

```bash
bash verify.sh /path/to/formal-conjectures /path/to/open-math-agents
```

The audit keeps the exact merged target definitions, the pinned ordinary Collatz definition, and the merged orbit-joining lemmas needed by the proofs.

[Left to Solve batch #305626](https://github.com/lefttosolve2/open-math-agents/pull/305626) · [Axiom report](AXIOMS.txt)
