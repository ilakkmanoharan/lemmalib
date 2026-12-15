# Repeated residue factors recover the exact seed class

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 14, 2026

## Statement

Let \(m\ge 2\) and let a residue-affine map have the branch \(T(n)=(a_r n+b_r)/m\) on residue \(r\pmod m\). Assume the selected numerator is divisible by \(m\) and \(\gcd(a_r,m)=1\) for each branch. For a prescribed word \(w\), let \(X_t(n)=(A_t n+B_t)/m^t\) be its formal rational state after the first \(t\) labels. Here \(A_t\) is the product of those branch multipliers. A realizer is an integer whose actual orbit has the prescribed residues.

Suppose equal factors of length \(L\ge1\) start at \(i<j\) and take \(k=j+L\). The length-\(k\) prefix has a unique realizing class \(c\pmod {m^k}\). For every integer \(n\),

\[
X_j(n)-X_i(n)\in m^L\mathbb Z
\quad\Longleftrightarrow\quad
n\equiv c\pmod {m^{j+L}}.
\]

## Proof

On a class realizing a prefix of length \(t\), changing the seed by \(m^t\) changes its depth-\(t\) state by \(A_t\). This is a unit modulo \(m\), so the \(m\) lifts to depth \(t+1\) give the \(m\) distinct next labels. Induction from the empty word gives the unique class at each depth. At the known realizer \(c\), the two equal factors imply \(m^L\mid T^j(c)-T^i(c)\) by the same class correspondence for their length-\(L\) word.

For arbitrary \(n\), multiplying the rational gap by \(m^j\) turns the condition into divisibility by \(m^{j+L}\) of

\[
(A_j-m^{j-i}A_i)n+B_j-m^{j-i}B_i.
\]

This expression vanishes modulo \(m^{j+L}\) at \(c\). Its coefficient of \(n\) is congruent to \(A_j\pmod m\) and thus coprime to \(m^{j+L}\). Subtraction and cancellation give the equivalence.

In the ternary seven-cycle map, the two-symbol word \((1,1)\) gives the gap \((n+8)/3\). Requiring that gap to lie in \(3\mathbb Z\) recovers \(n\equiv1\pmod9\). The unit hypothesis matters. For the identity map written with modulus \(2\) and multipliers \(2\) on both branches, the formal gap is always zero while the word \((0,0)\) is realized only by even seeds.

## Consequences and remaining question

Every symbol after the last first occurrence repeats an earlier label. Applying the length-one condition at each such position recovers a cofinal system of prefix classes and hence the entire inverse-limit seed. This makes the finite residue test exact. Whether an infinite path avoiding descent and its designated cycle has a positive ordinary seed remains open. The theorem applies only where the branch multipliers are units modulo the given modulus. For example, it covers shortcut Collatz and the ternary seven-cycle, while the Hilbert octant map includes nonunit coefficients.

## Prior work and verification

The binary converse is in [Left to Solve #251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) and [LemmaPilot #15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15). The earlier repeating-block and collision results are in [Left to Solve #251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) and [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056). The classical residue coding is due to [Terras](https://doi.org/10.4064/aa-30-3-241-252) and the adic coding is developed by [Bernstein and Lagarias](https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/3x-1-conjugacy-map/6975BB4A8C46CF6842217043AAF9EC13). The generalized residue-affine setting is studied by [Matthews and Watts](https://doi.org/10.4064/aa-43-2-167-175). The [59-map catalogue](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) already gives the coprime lift argument and documents the Hilbert nonunit example.

GitHub Codespaces checked `RepeatedResidue.repeated_factor_iff`, `repeated_residue_class`, `block_residues_iff`, `prefix_affine`, and `prefix_multiplier_coprime` using Lean 4.33.1 (`819816b2e0a3bf405af45ae5c7af2491d8f5bee6`). They each report `propext`, `Classical.choice`, and `Quot.sound`. The exact checked theorem starts with known realizing seed `c` and turns divisibility of the cleared affine gap into agreement with its itinerary through depth `j + L`. Run `lean Formal/RepeatedResidue.lean` from the research folder using the specified Lean version. See the [Lean source](Formal/RepeatedResidue.lean) and [kernel axiom report](Formal/AXIOMS.txt). Existence of a realizer for every prescribed word and the least-representative argument are paper proofs. The earlier binary declarations `cancel_odd` and `repeat_residue` have the same axiom dependencies at their earlier PR.

The Lean source and axiom report are a companion to the published paper's version 1. The manuscript in this folder preserves that release. [SciLayer article](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees)

OpenAI models assisted with the [shared research discussion](https://chatgpt.com/share/6b205b03-9194-83e9-a2cf-4e2dda1b088e). OpenAI Codex assisted with proof exposition, literature review and drafting this note.
