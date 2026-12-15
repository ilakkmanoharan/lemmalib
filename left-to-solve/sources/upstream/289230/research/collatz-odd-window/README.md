# Finite odd-count criterion for a single Collatz orbit

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416) · December 13, 2026. OpenAI Codex assisted with the argument and Lean formalization.

Let \(T\) be the ordinary Collatz map and \(S\) the shortcut map, which sends even \(x\) to \(x/2\) and odd \(x\) to \((3x+1)/2\). Put \(x_j=S^j(x)\), and let \(O_j(x)\) count odd inputs among the first \(j\) shortcut steps. The official target asks whether every positive seed has some ordinary iterate equal to 1. [Left to Solve target](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture)

For any cutoff \(M\), if \(x_i\ge M\) for every \(i<j\), then

\[
x_j 2^j M^{O_j(x)} \le x(3M+1)^{O_j(x)}.
\]

The even step satisfies \(2x_{i+1}=x_i\). At an odd step, \(2Mx_{i+1}=M(3x_i+1)\le (3M+1)x_i\). Apply these inequalities successively. This is the classical multiplicative orbit estimate in integer form. The earlier residue-27 analysis applied a fixed-cutoff estimate asymptotically to the lower odd frequency of a hypothetical nonhitter. The present estimate gives an explicit finite stopping implication for each individual seed at an arbitrary cutoff. [Monks and Yazinski, Lemma 4.2](https://monks.scranton.edu/files/pubs/AutoConjV13.pdf#page=8) · [Earlier residue-27 analysis and Lean evidence](https://github.com/lefttosolve2/open-math-agents/pull/288015)

Suppose \(2(3M+1)^p\le 2^qM^p\), \(x<M2^k\), and \(O_{qk}(x)\le pk\). If all states through step \(qk\) were at least \(M\), multiply the orbit estimate by \(M^{pk-O_{qk}(x)}\) and use \(M\le 3M+1\). Taking the \(k\)-th power of the assumed factor comparison and cancelling \((3M+1)^{pk}>0\) then gives \(2^kx_{qk}\le x\). The seed bound contradicts \(x_{qk}\ge M\). Thus some state by shortcut step \(qk\) is below \(M\).

At \((M,p,q)=(500,756,1200)\), the comparison follows from the exact integer inequalities \(35\cdot1501^{63}\le33\cdot 2^{100}500^{63}\) and \(2\cdot33^{12}\le35^{12}\). Therefore, for every positive \(x\) and every \(k\) with \(x<500\cdot2^k\) and \(O_{1200k}(x)\le756k\), the orbit reaches 1 by ordinary step \(2400k+258\). The orbit reaches a positive value below 500 within \(1200k\) shortcuts. The existing finite table supplies the next at most 129 shortcuts to 1. Every shortcut represents at most two ordinary steps. [Pinned below-500 certificate](https://github.com/lefttosolve2/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/SmallOrbit.lean) · [Axiom report for the prior certificate](https://github.com/lefttosolve2/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/AXIOMS-SMALL.txt)

Conversely, if the ordinary orbit reaches 1, then so does the shortcut orbit, since any intermediate step omitted by a shortcut goes from an odd input to \(3x+1\), which cannot equal 1. If the shortcut first reaches 1 at step \(t\), the remaining steps alternate between 1 and 2. For any \(k\ge x+t+1\), this gives both \(x<500\cdot2^k\) and \(2O_{1200k}(x)\le1200k+t+1\le1512k\). Existence of a qualifying \(k\) for every positive seed is consequently equivalent to the Collatz conjecture. Proving that odd-count condition for all positive seeds remains open.

The same factor comparison holds for every \(M\ge500\). Raise \(500(3M+1)\le1501M\) to the power 756, apply the comparison at 500, and cancel \(500^{756}\). Taking \(M=x\) gives a strict descent test for every \(x\ge500\) as soon as one positive \(k\) satisfies \(O_{1200k}(x)\le756k\). The size requirement holds because \(x<x2^k\) for positive \(k\). The finite table and strong induction then show that one such window per seed \(x\ge500\) suffices. Every least counterexample would have more than \(756k\) odd inputs for every positive \(k\), including the first 1200 shortcut steps.

Lean 4.33.1 in GitHub Codespaces verified the integer product estimate, both shortcut cutoff conclusions, and the correspondence between shortcut and ordinary prefix endpoints. It also verified `dyadic_window_hits_one_by` with the ordinary-time bound `2400*k+258` and `ordinary_hits_one_of_window` by strong induction, reusing and checking the pinned below-500 table through an equality of the two shortcut iterates. Its ordinary map tests `x % 2 = 0`, the arithmetic form of the `Even x` condition in the registered file. The converse from reaching 1 to satisfying the odd-count window is the mathematical argument above. [Standalone Lean source](Formal/OddWindowArithmetic.lean) · [Axiom report](Formal/AXIOMS-OddWindowArithmetic.txt) · [Pinned Formal Conjectures source](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/Wikipedia/CollatzConjecture.lean)

Replay the standalone source in GitHub Codespaces with `lean -DautoImplicit=false -DrelaxedAutoImplicit=false Formal/OddWindowArithmetic.lean` using Lean 4.33.1.

[LemmaPilot companion PR](https://github.com/ilakkmanoharan/LemmaPilot/pull/28)
