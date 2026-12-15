# Finite survivor mass and Dirichlet energy for the ordinary Collatz map

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)  
December 13, 2026

OpenAI Codex assisted with the exposition and Lean formalization.

## Survivor exhaustion

Let \(T(n)=n/2\) for even \(n\) and \(T(n)=3n+1\) for odd \(n\), with iteration in ordinary steps. Define

\[
S_{k,N}=\{1\le n\le N : n\le T^j(n)\text{ and }T^j(n)\ne1
                          \text{ for every }0\le j\le k\}.
\]

Using the cycle \(\{1,2,4\}\) in this definition instead of the state \(1\) changes the survival horizon by at most two ordinary steps. The two versions give the same eventual exhaustion condition. [Registered Collatz conjecture](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture) · [Shared research discussion, CA15–CA16](https://chatgpt.com/share/6b1f1c21-d508-83ea-a60f-942fc97ad7b7)

**Finite exhaustion criterion.** Every positive seed reaches \(1\) if and only if every finite interval \([1,N]\) has a horizon \(k\) with \(S_{k,N}=\varnothing\). For the forward implication take the maximum of the finitely many first hitting times. For the reverse implication, a least positive counterexample cannot reach \(1\) or descend to any smaller positive seed that reaches \(1\). The Collatz map preserves positivity, so a least counterexample would belong to its own finite window at every horizon. The Lean proof uses strong induction in place of choosing a least counterexample. Lean 4.33.1 checked this finite-exhaustion equivalence for the ordinary rule, expressed by parity modulo 2. [Checked Lean source](Formal/SurvivorExhaustion.lean) · [Axiom report](Formal/AXIOMS-SurvivorExhaustion.txt)

## Dirichlet mass and the finite mean

For a real exponent \(p>1\), put \(A_{k,N}(p)=\sum_{n\in S_{k,N}}n^{-p}\). The exhaustion criterion is equivalent to

\[
\forall\varepsilon>0\quad\exists k\quad\forall N\quad A_{k,N}(p)<\varepsilon.
\]

Given exhaustion, choose \(B\) with \(\sum_{n>B}n^{-p}<\varepsilon\), then choose a horizon that exhausts \([1,B]\). The finite mass is bounded by this tail uniformly over \(N\). Conversely, if a least counterexample is \(n\), then for every \(k\) the window \(N=n\) carries at least \(n^{-p}\). The same argument applies to any positive weight with uniformly small tails. The Dirichlet specialization supplies that tail premise by summability of the \(p\)-series.

For a real \(\sigma\), define

\[
D_{k,N}(\sigma+it)=\sum_{n\in S_{k,N}}n^{-\sigma}e^{-it\log n}.
\]

For each fixed finite \(k,N\) and \(H>0\), expand \(|D_{k,N}|^2\) and pair conjugate terms. The normalized integral over \([-H,H]\) equals

\[
\sum_{n,m\in S_{k,N}}
n^{-\sigma}m^{-\sigma}\,\operatorname{sinc}\!\left(H(\log n-\log m)\right).
\]

The sinc factor is \(1\) on the diagonal. For \(n\ne m\) the frequency difference is nonzero and the factor has absolute value at most \(1/(H|\log n-\log m|)\), so it tends to zero as \(H\to\infty\). The finite mean therefore tends to \(A_{k,N}(2\sigma)\). Classical mean value estimates give quantitative refinements for Dirichlet polynomials. [Montgomery and Vaughan, *Hilbert’s inequality*](https://doi.org/10.1112/jlms/s2-8.1.73)

For \(\sigma>1/2\), the diagonal limit is summable in the cutoff. Taking the frequency limit first, then the cutoff limit, then the horizon limit, the resulting energy vanishes exactly when the registered conjecture holds. Indeed, \(A_{k,N}(2\sigma)\) increases with \(N\), is bounded by the full \(p\)-series, and decreases with \(k\). Uniform finite-window smallness above gives vanishing of the cutoff limit by applying it with \(\varepsilon/2\). The reverse direction follows by bounding each finite sum by the cutoff limit. For any \(N\ge1\) the cutoff error after the frequency limit is at most \(N^{1-2\sigma}/(2\sigma-1)\) by integral comparison. The integration identity, this cutoff estimate, and the interpretation as successive limits are paper arguments. Uniform control in \(N\) before the frequency limit would need a separate estimate.

The residue-27 frontier bounds count cofactor classes modulo \(2^{27k}\) that still avoid the parity witness. A decaying fraction of such classes alone leaves a pointwise obstacle. For any fixed eligible cofactor \(q_0\), the hypothetical exceptional sets \(q\equiv q_0\pmod{2^{27k}}\) have fraction \(2^{-27k}\) at depth \(k\) and are nested, yet keep the seed \(27+4096q_0\) at every depth. Its individual contribution to the weighted mass of this family is \((27+4096q_0)^{-2\sigma}>0\) for every cutoff that includes it. Proving vanishing for the actual exceptional sets would still require showing that each fixed eligible cofactor eventually leaves. [Residue-27 parity-witness counts and pointwise restrictions](https://github.com/lefttosolve2/open-math-agents/pull/288015)

## Prior work and open claim

The earlier stopped-transport reduction sums the mass of all seeds that have yet to hit \(1\), including seeds that have already descended below their initial value. Its Lean result assumes a finite-prefix tail condition. The survivor criterion also removes descenders, proves the resulting induction principle against the registered ordinary step, derives the tail condition for a summable real weight, and identifies the finite Dirichlet energy with the weight at twice the exponent. [Earlier stopped-transport PR](https://github.com/lefttosolve2/open-math-agents/pull/278104) · [LemmaPilot stopped-transport companion](https://github.com/ilakkmanoharan/LemmaPilot/pull/20) · [Lagarias, *The 3x + 1 problem and its generalizations*](https://doi.org/10.2307/2322189)

The open hypothesis is that the finite survivor energies become arbitrarily small at a common horizon for all cutoffs, for any one fixed \(\sigma>1/2\). The exponent \(1/2\) comes from the summability of \(n^{-2\sigma}\).

## Reproduction

In GitHub Codespaces run `lean -DautoImplicit=false -DrelaxedAutoImplicit=false Formal/SurvivorExhaustion.lean` with Lean 4.33.1. The checked file uses Lean’s core libraries and prints its axiom dependencies. The (p)-series and log-frequency arguments in this note are paper proofs.
