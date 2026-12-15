# Cofinal amplification bounds for positive Collatz orbits

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

## Exact statement and open hypothesis

Let $x_0=n$ be a positive odd integer, $a_i=\nu_2(3x_i+1)$, and $x_{i+1}=(3x_i+1)/2^{a_i}$. Write $A_k=\sum_{i<k} a_i$ and $G_k=3^k/2^{A_k}$. For this fixed seed the following conditions are equivalent.

1. The odd-to-odd orbit is eventually periodic.
2. There is an integer $B\ge1$ such that for every $N$ some $k\ge N$ satisfies $3^k\le B\,2^{A_k}$.

**Open hypothesis.** Condition 2 holds for every positive odd seed. Its universal form is equivalent to the [registered boundedness hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H1). The separate [cycle-exclusion hypothesis](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R1.H2) is needed to conclude convergence to 1.

## Proof

The one-step formula gives $x_k=nG_k P_k$, with $P_k=\prod_{i<k}(1+1/(3x_i))\ge1$. Eventual periodicity implies bounded $x_k$ and hence bounded $G_k$.

For the reverse implication, an orbit that never repeats is injective and is a subsequence of an infinite shortcut orbit. Garcia and Tal's quantitative counting estimate bounds the number of its distinct values up to $X$ by $O(X^\beta\log(eX))$ for some $\beta<1$. On the shell $[2^r,2^{r+1})$ the reciprocal sum is therefore $O((r+1)2^{-r(1-\beta)})$. Summing shells and using $\log(1+u)\le u$ gives $n P_k\le C$ for some positive integer $C$ and all $k$. Then $x_k 2^{A_k}\le C3^k$. Under condition 2, arbitrarily late $x_k$ are at most $CB$. An injective natural-number sequence has only finitely many indices taking values at most $CB$. This contradiction gives a repeat, which makes the deterministic orbit eventually periodic. [Garcia and Tal, equation (6) and Corollary 1](https://doi.org/10.4064/aa-90-3-245-250)

The associated finite counting result needs no Collatz-specific sparsity input. For any injective natural sequence, some value among $x_0,\ldots,x_m$ is at least $m$. It follows that for any fixed $q,C\in\mathbb N$, a pointwise bound $x_k^{q+1}\le C(k+1)^q$ forces a repeat. Choosing $m=C2^q+1$ makes $m^{q+1}\le C(2m)^q$ impossible. This is the discrete counting step behind the elementary $5/6$ and prior ninth-power correction estimates. [Earlier correction PR and pinned Lean evidence](https://github.com/lefttosolve2/open-math-agents/pull/277414/commits/5bd217299386dfa2a9a77ef1346bf69bdc02f686)

## Lean evidence and reproduction

`Formal/SurplusCounting.lean` states the four natural-number claims `eventually_gt_of_injective`, `prefix_has_large_value`, `not_injective_of_power_bound`, and `not_injective_of_cofinal_ratio_bound`. The final claim assumes the integer comparison $x_k d_k\le C u_k$ and the cofinal comparison $u_k\le B d_k$, with positive $d_k$. It formalizes the counting and cancellation argument. The Collatz identity and the use of Garcia and Tal are supplied in the paper proof above. Run `lake env lean /absolute/path/to/Formal/SurplusCounting.lean` from a Mathlib project using the toolchain and dependency revision in `Formal/AXIOMS.txt`.

## Prior work and scope

The exact product identity and the link between summable reciprocals and drift are prior work. The new submission supplies a Lean-checkable natural-number interface for the cofinal bound and the finite power-counting lemma. The cofinal criterion's universal input remains open. [Lagarias's survey](https://arxiv.org/abs/2111.02635) · [Reciprocal sums and residues in Collatz orbits](https://hexagonmath.org/2611.00033v1) · [Shared research discussion](https://chatgpt.com/share/6b1df6ea-6fa8-83ea-bef9-ebb77dd7d69d)

**AI assistance.** OpenAI Codex assisted with mathematical exposition, drafting, and the Lean source.
