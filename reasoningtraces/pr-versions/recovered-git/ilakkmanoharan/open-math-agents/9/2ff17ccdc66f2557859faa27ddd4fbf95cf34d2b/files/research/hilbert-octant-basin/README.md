# The Hilbert octant map’s initial basin and boundary seed

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

## Exact result

Write $n=8q+r$ with $0\le r<8$. The map is $T(8q)=q$, $T(8q+1)=9q+3$, and $T(8q+r)=8(q+1)$ for $2\le r\le7$. Its designated cycle is $1\to3\to8\to1$. Let $N=8^{18}-15=18{,}014{,}398{,}509{,}481{,}969$. Every positive $n<N$ reaches the cycle by the block-return proof below. The endpoint $N$ first enters the cycle at iterate 55, as checked separately by the attached finite Lean evidence. In particular, every positive $n\le N$ enters the cycle.

The interval proof is from section 4.1 of *Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures*. Three-dimensional Hilbert traversals motivate the numbering of the eight branches. The result concerns integer iteration. [SciLayer preprint](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo version DOI](https://doi.org/10.5281/zenodo.25134345) · [Haverkort’s Hilbert traversal reference](https://arxiv.org/abs/1610.00155)

## Block return and descent

Set $x=n+15=8^ku$ with $8\nmid u$, and write $s=u\bmod8$ so $1\le s\le7$. While $8$ divides the shifted state, the unshifted state has residue 1 and the update multiplies the shifted state by $9/8$. After $k$ such updates its value is $9^k u$, of residue $s$. The unshifted value is divisible by 8 if $s=7$. If $s<7$, one rounding step adds $7-s$ before division. The shifted block return is
$$
x'=\frac{9^ku+112-s}{8}.
$$
The return is positive in unshifted coordinates. It decreases the seed exactly when $(8^{k+1}-9^k)u>112-s$.

- If $k=0$, the unshifted return is $q$ for original residue 0 and $q+1$ for residues 2 through 7. Both are strictly smaller than the positive starting value.
- If $k=1$, positivity gives $u\ge2$. The case $u=2$ is $n=1$ in the target cycle. Otherwise $55u\ge165>111\ge112-s$.
- If $k=2$, the coefficient is $431>111$. For $3\le k\le17$, the exact inequality $2\cdot9^{17}<15\cdot8^{17}$ gives $8^{k+1}-9^k>8^k/2\ge256>111$.

Every positive seed below $N$ has $k\le17$. Strong induction using these decreases gives the claimed initial basin. At $N$ the first block has 18 multiplying steps, one rounding step, and one division. It increases the seed. The later cycle entry at step 55 follows by exact computation in Lean.

## Formal evidence

[OctantBoundary.lean](OctantBoundary.lean) imports the exact published `Fractal59.rule30` and checks the increasing first block, absence of entry through step 54, and entry at step 55. The interval proof above uses integer arithmetic and strong induction. The earlier catalogue proof `Fractal59.rule30_certificate` checks the ordered cycle and its closure. Its published axiom report includes `propext`, `Quot.sound`, and `catalogue_cycle_check._native.native_decide.ax_1_1`. The new boundary audit uses kernel decision procedures. [Pinned catalogue Lean source](https://github.com/ilakkmanoharan/SciLayer/blob/ce7bda42ac3a58215bc873d59582a1e3433f8ed6/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal/Fractal59.lean) · [Catalogue axiom report](https://github.com/ilakkmanoharan/SciLayer/blob/ce7bda42ac3a58215bc873d59582a1e3433f8ed6/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal/axioms.txt) · [Boundary axiom report](AXIOMS.txt)

To reproduce in GitHub Codespaces, put the pinned `Fractal59.lean` beside `OctantBoundary.lean` and run:

```sh
lean +leanprover/lean4:v4.33.1 -o Fractal59.olean Fractal59.lean
LEAN_PATH=. lean +leanprover/lean4:v4.33.1 -DwarningAsError=true OctantBoundary.lean
```

## Remaining claim

Any least positive counterexample to universal entry must have $8^{18}\mid n+15$. The boundary certificate excludes the first such positive seed. It therefore suffices to prove that for each $q\ge2$ the seed $8^{18}q-15$ either enters the cycle or reaches a strictly smaller value. That pointwise claim remains open. This research record supports the pending Hilbert octant catalogue proposal. [Left to Solve proposal #273327](https://github.com/lefttosolve2/open-math-agents/pull/273327) · [LemmaPilot catalogue](https://ilakk-manoharan.vercel.app/projects/lemmapilot/collatz-conjecture/research/fractal/hilbert-octant-cycle-entry-conjecture)

OpenAI Codex assisted with the original research record and prepared and checked the boundary formalization and this note.
