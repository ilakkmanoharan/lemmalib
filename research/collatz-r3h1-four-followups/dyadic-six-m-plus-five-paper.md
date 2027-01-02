# A Half-Scale Reduction for Bad Collatz Starts in the `6m+5` Lane

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

Draft, December 21, 2026. OpenAI Codex assisted with formalization and drafting.

## Abstract

For the ordinary Collatz map, we split starts of the form `6m+5` by the parity of `m`. An even index reaches `9q+4` in three steps, and an odd index reaches `27q+26` in four. We prove that asymptotically vanishing dyadic counts of nonconvergent starts in both image lanes imply the corresponding count for `6m+5`. Lean 4.33.1 checked the exact conditional implication. Neither image-lane estimate is proved here, and the result does not establish Collatz convergence.

## Statement

Let `T(n)=n/2` when `n` is even and `T(n)=3n+1` when `n` is odd. Write `B(n)` if `T^[t](n)=1` for some natural `t`. For any affine lane `a(q)`, define

`E_a(K) = #{q < 2^K : not B(a(q))}`.

Consider the following two hypotheses:

* **H1:** For every positive integer `d`, there is `K₀` such that `d E_(9q+4)(K) ≤ 2^K` for every `K ≥ K₀`.
* **H2:** For every positive integer `d`, there is `K₀` such that `d E_(27q+26)(K) ≤ 2^K` for every `K ≥ K₀`.

**Theorem.** H1 and H2 imply that, for every positive integer `d`, there is `K₀` such that `d E_(6m+5)(K) ≤ 2^K` for every `K ≥ K₀`. This is the exact proposed target `OMA.R_CollatzConjecture_collatz_conjecture_R3_H1_R1_H2_R1_H2_R2.H2` of [Left to Solve PR #305626](https://github.com/lefttosolve2/open-math-agents/pull/305626).

## Proof

Direct calculation gives `T^[3](6(2q)+5)=9q+4` and `T^[4](6(2q+1)+5)=27q+26`. If the start in either class never hits 1, its image cannot hit 1. Thus the bad indices below `2^(L+1)` inject into the union of the bad even and odd image indices below `2^L`, so

`E_(6m+5)(L+1) ≤ E_(9q+4)(L) + E_(27q+26)(L)`.

Given `d`, choose `L` beyond both thresholds in H1 and H2. Multiplying the inequality by `d` gives at most `2^L+2^L=2^(L+1)`. Taking `K₀` one larger than the maximum of the two thresholds proves the theorem. The Lean proof uses the actual finite sets and ordinary Collatz iterates, including the base case.

## Scope and provenance

The two image-lane estimates are open hypotheses. The parent dyadic target awaits registration; this paper makes no checker acceptance claim. The earlier parent reduction and the three-way `3m+1` lane are separate results. The present proof contributes the exact two-lane transfer and the orbit identities.

The [Lean source](./dyadic-five/CollatzConjecture.collatz_conjecture.R3.H1.R1.H2.R1.H2.R2.H2.R1.lean) declares `H1`, `H2`, `even_index_lands`, `odd_index_lands`, and `main`. The [Codespaces axiom report](./AXIOMS.txt) records Lean 4.33.1, Formal Conjectures `9097e2f90e66d2f6244209cb1c07f7120d17ec53`, Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`, and proposed prerequisite head `4fb6b0c5a99bfbe57fb64d78a5c4d31cba5149cc`. `#print axioms` for `main` reports `[propext, Classical.choice, Quot.sound]`. The [checker fixture report](./NATIVE-CHECK.txt) records a passing original-import exact-target check against the proposed prerequisite; this does not establish upstream eligibility.

For reproduction in GitHub Codespaces, follow the [pinned source and verification instructions](./README.md). No local build was run for this manuscript.

## Related work

The parent common-target program and its earlier affine orbit joins appear in [Left to Solve PR #305626](https://github.com/lefttosolve2/open-math-agents/pull/305626). Some of the relevant joins also appear in Leslie Green, [*Algebraic Patterns in the Collatz Sequence*, version 1.20 (2026)](https://www.academia.edu/128874465/Algebraic_Patterns_in_the_Collatz_Sequence). This paper isolates the dyadic `6m+5` implication, with both residual estimates explicit.
