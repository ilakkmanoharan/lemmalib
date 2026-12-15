# Arithmetic progression rigidity for four expanding Collatz blocks

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 12, 2026. OpenAI Codex assisted with the proof and its Lean formalization. The four allowed blocks are from Manoharan’s [15-block minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum). The [shared research plan](https://chatgpt.com/share/6b1de3ca-1754-83ea-9fb8-9722054e00f9) proposed the gap theorem using affine corrections. The proof here uses a residue test modulo 64 at each intermediate block.

Let $T(n)=n/2$ for even $n$ and $T(n)=(3n+1)/2$ for odd $n$. A start survives $B$ aligned blocks if its next $B$ consecutive five-step parity words belong to $\{11110,11101,11011,10111\}$. The allowed starting residues modulo 32 are $\{7,9,15,27\}$. The exact first-block map satisfies

$$T^5(32q+r)=81q+T^5(r),\qquad (T^5(7),T^5(9),T^5(15),T^5(27))=(20,26,40,71).$$

If another allowed block follows, $T^5(n)$ is odd. The displayed formula restricts the starting residue modulo 64 to $\{27,39,41,47\}$. The ten unordered pair sums of this set, allowing repeats, are distinct modulo 64. Thus if $a,a+d,a+2d$ all have at least two blocks left, their three residues agree modulo 64. The first block maps them to a progression with gap $81d/32$. In particular, $64\mid d$ at the first of two or more blocks.

With just one block left, the allowed residues modulo 32 force any progression gap to be $0$, $12$ or $20$ modulo 32, hence divisible by 4. At each earlier block the gap is divisible by 32 and changes by the factor $81/32$. Because $81$ is coprime to $32$, a progression surviving $B\ge1$ blocks has gap divisible by $4\cdot32^{B-1}$. No positive fixed gap satisfies this for all $B$. Consequently, the set of starts that survive these four aligned blocks forever has no nonconstant three-term arithmetic progression.

## Counting the progressions at each depth

Each surviving word of $B-1$ blocks determines one lift class $a_0+32^{B-1}q$. On that class the block map after $B-1$ blocks has the form $y_0+81^{B-1}q$. To see both facts, start with the empty word and induct. At each extension, specifying the next allowed residue gives exactly one value of $q$ modulo 32, since the multiplier $81^{B-1}$ is odd. The next affine identity increases the modulus and the multiplier by factors of 32 and 81 respectively. There are consequently $4^{B-1}$ such lift classes at depth $B-1$.

A progression surviving $B$ blocks has the same first $B-1$ blocks at all three starts by midpoint propagation. In each lift class the bijection $q\mapsto y_0+81^{B-1}q\pmod{32}$ preserves ordered modular progressions. The allowed final residues have precisely two nonconstant ordered three-term progressions, $(15,27,7)$ and $(7,27,15)$. Therefore there are exactly $2\cdot4^{B-1}$ ordered nonconstant progressions among the surviving residues modulo $32^B$. This counting argument extends the finite enumeration in the shared research plan. It is a paper proof.

The proof leaves open whether an individual start survives these blocks forever. It also leaves open orbits with other parity blocks. The registered Collatz theorem requires every positive start to reach 1 under the ordinary map. [Exact Left to Solve target](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture)

## Lean verification

Lean 4.33.1 checked `CollatzFourBlock.midpoint_propagates`, `CollatzFourBlock.surviving_progression_gap`, and `CollatzFourBlock.no_infinite_surviving_progression` in GitHub Codespaces, using Formal Conjectures checkout `9097e2f90e66d2f6244209cb1c07f7120d17ec53` for its Lake environment. Each declaration reports `[propext, Quot.sound]`. Run `lake env lean -j 1 -DElab.async=false /path/to/FourBlockRigidity.lean` from that environment. The counting argument at all depths is recorded above as a paper proof. Exact-integer enumeration in Codespaces gave counts 2, 8, 32, 128, and 512 through depth five.
