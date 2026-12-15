# A seed-dependent logarithmic correction bound for Collatz

Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416) · December 13, 2026. OpenAI Codex assisted with research, drafting, and Lean formalization. [Shared logarithmic discrepancy proposal](https://chatgpt.com/share/6b1f1c21-d508-83ea-a60f-942fc97ad7b7)

## Finite bound

Let $C$ be the ordinary Collatz map and $x_i=C^i(n)$ with $n>0$. Define $s(x)=-\log 2$ for even $x$ and $s(x)=\log 3$ otherwise. Set $L_k=\sum_{i<k}s(x_i)$ and $B(b,k)=\tfrac13\sum_{j<k}(b+j)^{-1}$ for $b>0$. If the first $k$ states are distinct and are at least $b$, then

$$0\le \log x_k-\log n-L_k\le B(b,k).$$

For an even state the step has no correction. For an odd state $x$, $3x+1=3x(1+1/(3x))$ gives correction $\log(1+1/(3x))$, bounded between zero and $1/(3x)$. Sum the step identities and telescope. The $j$-th state in the sorted list of $k$ distinct states is at least $b+j$, so the reciprocal sum is at most $3B(b,k)$.

On a prefix that has stayed at or above its seed, take $b=n$. If its first $k$ states are distinct and $L_k+B(n,k)<0$, then at least one state by time $k$ lies below $n$. If every state were at least $n$, the bound would contradict $\log x_k\ge\log n$.

## Open hypothesis and reduction

The proposed input `ForcedLogDeficit` says that each injective orbit of a seed $n>1$ that never goes below $n$ has a time $k$ with $L_k+B(n,k)<0$. This is equivalent to the absence of injective positive orbits. In one direction, take any injective positive orbit and start its tail at its least visited value. The tail stays at or above that value, is injective, and cannot start at 1 because 1 is periodic. The hypothesized deficit forces strict descent, a contradiction. In the other direction the injectivity premise never holds.

Combining the hypothesis with the registered cycle exclusion `R1.H2` implies the exact Left to Solve theorem. If an orbit repeats, the repeated state is periodic. The cycle exclusion puts that state at 1, 2, or 4, each of which reaches 1. In the usual boundedness formulation, any bounded positive orbit repeats by the pigeonhole principle, and any repeating orbit has only finitely many distinct states. The forced-deficit condition therefore addresses the same unresolved branch as universal boundedness, `R1.H1`. [Exact target](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture) · [Boundedness](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H1) · [Cycle exclusion](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H2)

## Relation to prior work

The scalar step estimate and parity decomposition are standard. This note derives the seed-shifted finite harmonic budget and connects it to the ordinary-map theorem through a Lean-checked certificate reduction. The earlier finite-wave work uses distinct odd states and additional arithmetic restrictions to sharpen its correction estimates. García and Tal's orbit-sparsity result gives a stronger asymptotic setting for escaping orbits. Tao's logarithmic-density theorem addresses almost all starts. A proof of the forced deficit for every applicable seed remains open. [Lagarias survey](https://arxiv.org/abs/2111.02635) · [Earlier finite correction, Left to Solve #277414](https://github.com/lefttosolve2/open-math-agents/pull/277414) · [García and Tal](https://doi.org/10.4064/aa-90-3-245-250) · [Tao](https://doi.org/10.1017/fmp.2022.8)

## Reproduction

Lean 4.33.1 checked `forced_iff_no_injective` and `collatz_of_certificate` for the ordinary rule, expressed by parity modulo 2. The file treats the soundness of a finite descent certificate as an explicit hypothesis. The logarithmic inequalities above give the paper proof of soundness for this certificate. In GitHub Codespaces run `lean -DautoImplicit=false -DrelaxedAutoImplicit=false Formal/HarmonicCriterion.lean`. [Checked Lean source](Formal/HarmonicCriterion.lean) · [Axiom report](Formal/AXIOMS-HarmonicCriterion.txt)
