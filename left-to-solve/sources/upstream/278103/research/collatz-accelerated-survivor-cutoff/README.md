# Odd-to-odd Collatz affine cutoffs and persistent survivors

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

This supporting research applies the shared roadmap's R3 and R6 to the odd-only map $S(x)=(3x+1)/2^{v_2(3x+1)}$. It supplies separately checkable integer identities for the affine endpoint and per-prefix survival tests. The cutoff translates the author's previous shortcut parity sieve to the valuation words of the odd-only map. [Shared Collatz roadmap](https://chatgpt.com/share/6b1df6ea-6fa8-83ea-bef9-ebb77dd7d69d) · [Earlier shortcut cutoff](https://sci-layer.vercel.app/articles/collatz-fractal-energy-first-descent) · [Companion manuscript](manuscript.md)

## Statement and scope

Write $x_j=S^j(n)$, $a_j=v_2(3x_j+1)$, $A_j=\sum_{i<j}a_i$, $C_0=0$, and $C_{j+1}=3C_j+2^{A_j}$. The endpoint satisfies $2^{A_j}x_j=3^j n+C_j$. Thus $n\le x_j$ is equivalent to $2^{A_j}n\le 3^j n+C_j$. When $3^j\le2^{A_j}$, Lean checks the equivalent condition $(2^{A_j}-3^j)n\le C_j$. For each fixed valuation word, the finite-paper argument intersects these inequalities with its start class modulo $2^{A_j+1}$.

The formal module accepts natural sequences satisfying $2^{a_i}x_{i+1}=3x_i+1$. It checks the affine identity, survival comparison, contracting-prefix cutoff, and a related rational budget that forces descent. The rational budget checks that $3001^k<2^{A_k}1000^k$ suffices for some $i\le k$ with $x_i<x_0$ when $x_0\ge1000$. Its existence on every eligible start is the open issue in the registered prefix hypothesis. The residue realization theorem, full-word intersection, exact ordinary-time bridge, and infinite nested-set argument appear in the manuscript. [Registered R2.H2](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture.R2.H2)

## Open hypothesis

For an infinite word of positive valuations $a_0,a_1,\ldots$, let $F_k$ consist of the odd $n>1$ whose first $k$ valuations agree with the word and whose odd-only iterates through time $k$ are all at least $n$. The hypothesis is

> For every infinite valuation word with $F_k\ne\varnothing$ for all $k$, and every integer $B$, there is a depth $k$ such that every $n\in F_k$ exceeds $B$.

The manuscript proves equivalence to universal first descent by nesting and stabilization of bounded minima. A branch with nonempty $F_k$ at every depth and with a single contracting multiplicative prefix would have a fixed positive survivor because it enters a finite set. Whether any positive seed survives every prefix remains open. [Earlier surviving branches and finite plateaus](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) · [Registered classical Collatz conjecture](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture)

## Reproduction and credit

In a Left to Solve GitHub Codespace with the repository toolchain and Mathlib, run the following from the repository root after the checker has initialized its Mathlib workspace.

~~~sh
research_root="$PWD"
cd "$research_root/.oma/formal-conjectures"
lake env lean "$research_root/research/collatz-accelerated-survivor-cutoff/Formal/CollatzAffineSurvivors.lean"
~~~

The bundled declaration-level [axiom report](Formal/AXIOMS.txt) records the toolchain and output. OpenAI Codex substantially assisted the mathematical exposition, drafting, and Lean formalization. Classical parity coding and affine iteration are credited in the manuscript. [Terras](https://doi.org/10.4064/aa-30-3-241-252) · [Lagarias](https://arxiv.org/abs/2111.02635) · [Tao](https://doi.org/10.1017/fmp.2022.8)
