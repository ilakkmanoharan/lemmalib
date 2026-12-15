# Exact maximal halving blocks and the Collatz block-descent hypothesis

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

This supporting research develops the shared roadmap's R2 and R5. It checks the parity at each paired step of the initial single-halving run and the ordinary time of the full block endpoint. The prior parity-prefix work already checked shorter affine run identities and used them on the registered parity-count path. [Shared Collatz roadmap](https://chatgpt.com/share/6b1df6ea-6fa8-83ea-bef9-ebb77dd7d69d) · [Companion manuscript, §§2 and 5](https://github.com/lefttosolve2/open-math-agents/blob/01e6f8d9a02e30d702a71c0bf9127be83173c4e4/research/collatz-accelerated-survivor-cutoff/manuscript.md) · [Prior affine-tail submission](https://github.com/lefttosolve2/open-math-agents/pull/248096) · [Prior finite-wave and residue study](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping)

## Statement and scope

Let $T$ be the ordinary map and $S$ the odd-only map. For odd $n\ge1$, write $n+1=2^r u$ with $u$ odd, and put $s=v_2(3^r u-1)$. The first $r-1$ odd-to-odd steps use exactly one halving. The $r$-th uses $1+s$. Its endpoint, $B(n)=(3^r u-1)/2^s$, is $S^r(n)=T^{2r+s}(n)$.

The Lean module uses natural factorizations. Its first parity declaration proves $T^{2j}(n)$ odd for all $j<r$ and $T^{2r}(n)$ even when $n+1=2^r u$ and $u$ is odd. The endpoint declaration proves $T^{2r+s}(n)=v$ whenever $n+1=2^r u$ and $3^r u=2^s v+1$. Odd $v$ specifies the complete halving run in the manuscript interpretation. The module also checks three-step descent for $n=4q+1>1$ and the ordinary eventual-descent equivalence. The latter is a direct instance of the author's previously checked rank criterion. [Earlier geometric descent criterion](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note)

## Open hypothesis

> For every odd integer $n>1$, there is $j\ge1$ with $B^j(n)<n$.

Every block attains its minimum at an endpoint. The one-halving transitions increase the odd input, and the final halving run decreases to the next odd endpoint. Thus an ordinary descent from an odd start occurs exactly when one of the block endpoints falls below the start. Strong induction and the immediate descent of an even seed then give the ordinary conjecture if the block hypothesis holds. Its universal statement remains open. [Registered classical Collatz conjecture](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture)

## Reproduction and credit

In a Left to Solve GitHub Codespace with the repository toolchain and Mathlib, run the following from the repository root after the checker has initialized its Mathlib workspace.

~~~sh
research_root="$PWD"
cd "$research_root/.oma/formal-conjectures"
lake env lean "$research_root/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean"
~~~

The bundled declaration-level [axiom report](Formal/AXIOMS.txt) records the toolchain and output. OpenAI Codex substantially assisted the mathematical exposition, drafting, and Lean formalization. [Classical background](https://arxiv.org/abs/2111.02635)
