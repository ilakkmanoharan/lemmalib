# Milestone coverage

LemmaLib has no root proof of Collatz or Beal. Andrew Sutherland independently checked OpenAI’s external Lean proof of the exact Beal statement in December 2026. LemmaLib’s own Beal milestones track Manoharan’s normalization, local certificates, and branch assembly. [Independent Beal verification](https://math.mit.edu/~drew/beal/) A percentage below measures a fixed list of named local milestones. All entries have equal weight for this table. A finite theorem or a checked implication satisfies its own milestone, while its universal premises retain their own entries.

| Problem | Exact root in LemmaLib | Documented milestone coverage |
| --- | --- | ---: |
| [Collatz](collatz/) | Open | 3 of 6 (50%) |
| [Beal](beal/) | No LemmaLib proof | 2 of 5 (40%) |

## Collatz

| Milestone | Evidence |
| --- | --- |
| Finite stopping and parity certificates | Complete for the indexed finite scopes. [Finite parity count PR](https://github.com/lefttosolve2/open-math-agents/pull/231185) |
| Finite odd-window descent implication | Complete under its explicit window premise. [Analytic reductions paper](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) |
| Finite survivor exhaustion equivalence | Complete as an equivalence. [Survivor energy PR](https://github.com/lefttosolve2/open-math-agents/pull/289150) |
| Exclude every nontrivial positive cycle | Open |
| Exclude every escaping positive orbit | Open |
| Prove the exact universal target | Open. [Exact target](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture) |

## Beal

| Milestone | Evidence |
| --- | --- |
| Normalize exponents and characterize the resulting target | Complete as an equivalence. [Normalization paper](https://sci-layer.vercel.app/articles/beal-normalization-and-branch-interfaces) |
| Compose the three normalized signature branches | Complete as a conditional composition. [Proof and dependencies](beal/) |
| Resolve every repeated-exponent signature | Open. [Local residue certificates](https://sci-layer.vercel.app/articles/beal-local-residue-certificates) |
| Resolve every distinct signature containing a fourth power | Open |
| Resolve every distinct odd-prime signature | Open. [Exact target](https://lefttosolve.com/p/BealConjecture.beal_conjecture) |

The denominators are the rows shown here. They describe this library’s chosen research milestones. Coverage will change if these lists or evidence change. The archived proofs and provenance views record the checked scope at declaration level.
