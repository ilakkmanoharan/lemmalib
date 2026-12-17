# Bounded orbit meetings and periodic residue restrictions for Collatz

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 16, 2026. OpenAI Codex assisted with prior-work searches, Lean formalization, and drafting.

The ordinary map $C$ halves even naturals and sends odd naturals to $3n+1$. The root conjecture asks, for every $n>0$, for a natural $t$ with $C^t(n)=1$. The seed 1 satisfies the statement with $t=0$, and 0 is fixed and outside the root statement. For example, $3,10,5,16,8,4,2,1$ is the ordinary orbit from 3 through its first hit of 1. [Pinned upstream declaration](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/Wikipedia/CollatzConjecture.lean#L44-L55)

## Weighted pair reduction

The exact registered step `R3.H1.R4.H2` asks whether for every positive integer $d$ and threshold $M$ there is $X\ge M$ such that

$$
 d\sum_{\substack{1\le b<X\\ C^t(b)\ne1\;\forall t}} \frac1b
 < \sum_{k<X}\frac1{k+1}.
$$

The proposed reduction uses two hypotheses.

1. The basin of 1 has positive lower natural density. There are positive $c$ and a cutoff $N$ such that $X\le c\cdot\#\{a<X:a\text{ reaches }1\}$ for all $X\ge N$. This is the target-1 case of Lech Mazur’s predecessor-density theorem. The Lean reduction retains it as an explicit hypothesis. [Mazur’s theorem and source evidence](https://www.proofatlas.ai/proofs/artifact.collatz.predecessors_positive_lower_density.v001.html)
2. For every positive integer $D$ and threshold $M$, there are $X\ge M$ and a finite deadline $T$ such that $D$ times the reciprocal-weighted mass of nonmeeting ordered pairs $(a,b)$, with $0\le a<X$ and $1\le b<X$, is strictly less than $X\sum_{k<X}1/(k+1)$. A pair contributes $1/b$ if there are no $i,j\le T$ with $C^i(a)=C^j(b)$. This estimate is open. Even with unrestricted $T$, the assertion quantifies over all accuracy parameters and arbitrarily large cutoffs.

For an anchor that reaches 1 and a start that misses 1, the two orbits cannot meet. If they meet after the anchor’s first hit of 1, a later visit is available from the three-cycle through 1. Thus the pair mass is at least the count of anchors that reach 1 times the logarithmic mass of starts that miss 1. Apply the second hypothesis at $D=dc$ and $X\ge\max(M,N,1)$, use the first hypothesis, and cancel $X$. This proves the exact registered step. [Registered step](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H1.R4.H2) · [Pinned parent](https://github.com/lefttosolve2/open-math-agents/blob/8e4bac0a3114f77bb77394cca4ad9e1d600a9ff0/reductions/CollatzConjecture.collatz_conjecture.R3.H1.R4.lean)

## Sparse anchors and a common endpoint

For any natural-valued map $f$, let $A$ be a finite pool of anchors. Count the ordered pairs $(a,b)\in A\times[0,X)$ that fail to meet with each clock at most $T$. If the number of failures times $d$ is less than $|A|X$, an anchor has fewer than $X/d$ misses when $d>0$. For a successful pair $f^i(a)=f^j(b)$, advance both sides $T-i$ more steps. The start $b$ reaches the common endpoint $f^T(a)$ within $2T$ steps. Strictness rules out an empty pool. For Collatz and positive anchors this yields the exact common-target hypothesis `R3.H1` if the estimate holds at arbitrarily large cutoffs for each $d>0$. The pool may depend on $X$. [Registered common-target hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R3.H1)

The earlier pointwise orbit-intersection reduction used smaller starts in specific residue classes and a shortcut map. The finite rectangular count above places no size order on the two starts and allows distinct meeting times. Petojević and Tamura study balanced coalescence at a common time with equal branch counts. Their estimates address a different sampling condition, and this work leaves the two pair-density estimates open. [Earlier pointwise work](https://github.com/ilakkmanoharan/open-math-agents/pull/5) · [Petojević and Tamura](https://arxiv.org/abs/2611.39424)

## Periodic minima modulo 96

An independent arithmetic check shows that if $3\mid C^k(n)$, every step in that length-(k) segment was a halving, and $n=2^k C^k(n)$. In particular a positive periodic orbit cannot contain a multiple of 3. Every periodic orbit minimum greater than 1 must lie in one of the eight classes $7,31,47,59,71,79,91,95\pmod{96}$. The proof combines the modulo-3 restriction with the modulo-4 minimum condition and four explicit short descents for starts congruent to $3,11,19,23\pmod{32}$. The eight-class descent claim still requires a proof. This sieve uses a small modulus and can be combined with finer existing cycle sieves. [Registered periodic-descent step](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H2.R1.H3)

The registered cycle corridor has 19 classes modulo 256 and three lifts of each class modulo 768. The new reduction eliminates the lift divisible by 3 in each class. Its two hypotheses cover residues 1 and 2 modulo 3 with every cutoff, period, power, and return assumption from the exact parent. Both remain open. [Registered cycle corridor](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H2.R1.H3.R3.H3) · [Cycle audit](cycle-kernel-audit.md)

## Verification and submission

GitHub Codespaces replayed 13 named declarations on Lean 4.33.1. The two reduction proofs and the exact bridges preserve the pinned Collatz definition and the registered statements in the focused replay. The generic pair theorem also compiled independently with its original imports. The current Left to Solve linter accepted both reduction files and identified their merged prerequisites. Collatz remains open. [Axiom report](AXIOMS.txt) · [Left to Solve batch #304872](https://github.com/lefttosolve2/open-math-agents/pull/304872) · [Signed revision](https://github.com/ilakkmanoharan/open-math-agents/commit/1c234f6ae5d5bea99b413f171cf52c693c82ba11)

Run the focused audit in a GitHub Codespace with prepared checkouts at the pinned revisions.

```bash
bash verify.sh /path/to/formal-conjectures /path/to/open-math-agents
```

The batch pull request tracks the official integration checks for both reduction files.
