# A finite correction bound for Collatz waves

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 12, 2026

Let \(x_0,\ldots,x_t\) be consecutive odd states of an ordinary Collatz
orbit. With \(a_j=\nu_2(3x_j+1)\), each transition is
\(2^{a_j}x_{j+1}=3x_j+1\). Define
\(A_t=\sum_{j<t}a_j\) and \(R_t=\prod_{j<t}(1+1/(3x_j))\). Then
\[
\frac{x_t}{x_0}=\frac{3^t}{2^{A_t}}R_t.
\]
The [shared Collatz advice](https://chatgpt.com/share/6b1de3ca-1754-83ea-9fb8-9722054e00f9)
uses distinct odd states to control the correction \(R_t\). Each odd
state reached from a preceding odd state is also coprime to \(3\), since
\(2^{a_j}x_{j+1}\equiv1\pmod3\). This improves the exponent of the finite
correction bound.

## Finite bound

Suppose the \(t\) input states \(x_0,\ldots,x_{t-1}\) are pairwise distinct,
coprime to \(3\), and at least \(M\), with \(M\ge5\). Then
\[
R_t^9\le \frac{3M+9t-7}{3M-7}.
\]
In particular, if
\[
2^{9A_t}(3M-7)>3^{9t}(3M+9t-7),
\]
then \(x_t<x_0\). This test uses only integer arithmetic. If the first
odd input is a multiple of \(3\), its factor can be kept separate and the
bound applied to the remaining inputs.

**Proof.** In increasing order, the allowable odd integers have residues
\(1,5\pmod6\), so their gaps alternate between \(2\) and \(4\). The
\(j\)-th smallest input, indexed from zero, is therefore at least
\(M+3j-1\). Call this input \(y_j\).

For \(q\ge0\), the binomial theorem gives
\((1+q)^9(1-4q)\le1+5q\). The coefficient of \(q^k\) for \(2\le k\le10\)
is \(\binom9k-4\binom9{k-1}\le0\), since the ratio of the binomial
coefficients is \((10-k)/k\le4\). With \(q=1/(3y_j)\), this gives
\[
\left(1+\frac{1}{3y_j}\right)^9
\le \frac{3y_j+5}{3y_j-4}
\le \frac{3M+9j+2}{3M+9j-7}.
\]
The last inequality uses that \((3y+5)/(3y-4)=1+9/(3y-4)\) decreases
for \(y>4/3\). The product telescopes because \(3M+9j+2=3M+9(j+1)-7\).
Combining the result with the transition identity proves the descent test.

The exponent \(1/9\) is optimal for arbitrary sets with these residue
restrictions. For the \(t\) smallest allowed integers at least \(M\),
\(y_j=3j+O_M(1)\) and \(\log(1+1/(3y_j))=1/(9j)+O_M(j^{-2})\) for
\(j\ge1\). Summing gives \(\log R_t=(1/9)\log t+O_M(1)\). A better
exponent for Collatz trajectories would therefore have to use restrictions
on which states can occur together along an orbit.

## Divergent orbits and cycles

For a divergent orbit, discard its first odd state and start again at the
minimum \(M\) of the remaining odd states. Every later odd state is at
least \(M\), all are coprime to \(3\), and no state can repeat. Hence each
prefix of length \(t\) must obey
\[
A_t-t\log_2 3\le \frac19\log_2\!\left(1+\frac{9t}{3M-7}\right).
\]
The same inequality holds over one period of a nontrivial cycle beginning
at its least odd state \(M\). For that period the left side is positive
because \(x_t=x_0\) and every correction factor exceeds one.

Garcia and Tal's orbit-count estimate yields a stronger asymptotic
bound for divergent orbits. For some \(\eta>0\), the number of distinct
orbit values in \([2^r,2^{r+1})\) is \(O((r+1)2^{r(1-\eta)})\). Each value
in that shell contributes at most \(2^{-r}\) to the reciprocal sum, so
\(\sum_j1/x_j\) converges and \(R_t\) is bounded along any single divergent
orbit. The finite estimate here gives an explicit elementary bound in
terms of the minimum input and prefix length. Neither bound supplies a
prefix satisfying the descent test for every starting value. [Garcia and
Tal, equation (6) and Corollary 1](https://doi.org/10.4064/aa-90-3-245-250)

## Lean verification

[FiniteCorrection.lean](FiniteCorrection.lean) verifies the residue spacing and
the rational-product bound for a sorted list of states. It checked in GitHub
Codespaces on `leanprover/lean4:v4.33.1`, using the project’s cached Mathlib.
From a matching Mathlib project, run `lake env lean /path/to/FiniteCorrection.lean`.
The kernel reports the following dependencies.

| Declaration in `CollatzWaveDamping` | `#print axioms` |
| --- | --- |
| `sorted_residue_lower_envelope` | `propext`, `Quot.sound` |
| `sorted_residue_correction` | `propext`, `Classical.choice`, `Quot.sound` |

The transition identity, preservation of the residues along the orbit, and the
descent and periodicity implications are proved above on paper.

OpenAI Codex assisted with the derivation and drafting.
