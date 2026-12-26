# Four follow-up reductions for the Collatz common-target hypothesis

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 17, 2026. OpenAI Codex assisted with prior-work checks, proof development, formalization, and drafting.

These implications target the four proposed children of Left to Solve batch #305626. Each target is read from the exact proposed reduction at GitHub head `4fb6b0c5a99bfbe57fb64d78a5c4d31cba5149cc`. A child becomes eligible for a desk lease and a matching submission after its prerequisite lands and the catalogue registers the child. The eight proposed estimates, `R3.H1`, and the original conjecture remain open. [Prerequisite batch](https://github.com/lefttosolve2/open-math-agents/pull/305626) · [Common-target hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H1)

Write (B(n)) for the assertion that the ordinary Collatz orbit starting at (n) reaches 1. The ordinary convention halves even inputs and sends odd inputs to (3n+1). All orbit identities in the formalization use this convention. Here a bad start means that (B(n)) fails.

- **Dyadic `3m+1` lane.** Three disjoint index classes return to the same lane. The classes (4j+1), (16j+12), and (32j+3) return to indices (j), (3j+2), and (3j) in two, five, and six steps. The resulting dyadic inequality contracts the recursive contribution by (5/8). The two remaining hypotheses bound the bad (6j+1) starts with (j\bmod8\ne6) and the bad (6j+5) starts with (j\bmod8\ne0). A natural-number induction transfers the two estimates to the proposed parent.
- **Dyadic `6m+5` lane.** The even index (m=2q) reaches (9q+4) in three steps and the odd index (m=2q+1) reaches (27q+26) in four. Each index below (2^{L+1}) gives a lane index below (2^L). Adding the two half-scale estimates proves the required bound at the next scale.
- **Even harmonic mismatch.** Only positions (8j) and (8j+4) contribute. The former reduces to the three basin labels at (j,9j+2,9j+1) with (j\bmod8\ne3). The latter reduces to a pair of labels at (3j+2,27j+17). The decomposition keeps the original reciprocal weights.
- **Odd harmonic mismatch.** The two lanes are (8j+5) and (4j+3). The first reduces to the labels at (3j+2,4j+3,18j+13), and the second to (6j+5,j+1,18j+17). Lifting the earlier join at (47\bmod64) rules out two more classes, (31\bmod128) and (191\bmod256). Nonnegative reindexing bounds the original reciprocal weights by the usual harmonic weights on the lane indices.

The earlier batch uses affine orbit joins that appear as paths or subpaths in Leslie Green’s diagrams. The present work reuses the pinned Lean certificates and applies them to the harmonic mismatch predicate. [Green, *Algebraic Patterns in the Collatz Sequence*, version 1.20, October 2026](https://www.academia.edu/128874465/Algebraic_Patterns_in_the_Collatz_Sequence)

## Reproduction

Replay the proofs in GitHub Codespaces with Lean 4.33.1 and Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`. Supply a directory containing the pinned Formal Conjectures file as `FormalCollatz.lean`, the original merged R3 reduction as `R3.lean`, the merged R3.H1.R3 reduction as `BasinPrerequisite.lean`, and the merged R3.H1.R3.H2.R2 reduction as `MixedPrerequisite.lean`. Supply the two checked #305626 files as `ParentParity.lean` and `ParentMixed.lean`. The replay retains the exact target definitions and needed Lean declarations with a smaller set of Mathlib imports.

```bash
bash verify.sh PINNED_SOURCES MATHLIB_PROJECT PATH_TO_CANDIDATE
```

`NATIVE-CHECK.txt` records a second Codespaces run using the original imports and the pinned Left to Solve `tools/check.sh`. To reproduce it, use a disposable checkout of the pinned Formal Conjectures commit with the Mathlib cache and a checkout of the listed checker pin. Stage the two exact prerequisite files from #305626 and the four candidates under the checker’s `reductions/` directory. From the checker checkout, run `OMA_FC=FORMAL_CONJECTURES OMA_LINT_MERGED=1 bash tools/check.sh reductions/CANDIDATE.lean VERDICT.json` for each candidate. All four local checker runs passed the exact-target guard and the axiom audit. The catalogue still needs to register the parent hypotheses before the four follow-ups can be filed upstream.
