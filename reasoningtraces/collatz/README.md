# Classical Collatz dependencies

[Modular source, papers, PRs, and dependencies](../modular/)

Research contributions by **Ilakkuvaselvi Manoharan**, Independent Researcher, Naperville, Illinois, USA. [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

The library's root is the ordinary Collatz conjecture. Every positive seed must reach 1 under the map that halves an even input and sends an odd input to `3n + 1`. Shortcut and odd-only results carry separate clocks. The root remains unresolved in LemmaLib. [Registered target](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture) · [Pinned statement](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/Wikipedia/CollatzConjecture.lean)

```mermaid
flowchart LR
    range["R2.H1 · finite range below 1,000"] --> r2["R2 · finite range plus parity budget"]
    budget["R2.H2 · parity budget for all residual seeds"] --> r2
    bounded["R1.H1 · universal boundedness"] --> r1["R1 · boundedness plus cycle exclusion"]
    cycles["R1.H2 · positive cycle exclusion"] --> r1
    covered["R3.H1 · common target on selected intervals"] --> r3["R3 · near coverage plus predecessor density"]
    pred["R3.H2 · positive predecessor density"] --> r3
    r1 -->|alternative conditional proof| root["Classical Collatz · open in LemmaLib"]
    r2 -->|alternative conditional proof| root
    r3 -->|alternative conditional proof| root
    h4608["84 and 28 residue obligations"] --> s4608["#244188 · modulo-4,608 sieve"]
    s4608 -.->|reduces a descendant| bounded
    finite["#231185 · finite 240-step certificate"] --> split["#225197 · split at 32,768"]
    tail["Shifted tail obligations"] --> r27["#248096 · residue-27 refinement"]
    r27 -->|reduces the tail input| split
    split -.->|reduces a descendant| budget
    more["Two universal fixed odd-count windows"] --> window["#291503 · submitted reduction"]
    window -.->|reduces a descendant| budget
    strict["Universal eventual strict descent"] --> equivalence["Lean-checked descent equivalence"]
    equivalence -->|research route| root
    parity["Exact finite parity words"] -.->|supplies finite evidence| strict
```

Each solid edge into a registered reduction supplies an explicit premise. The three root reductions are alternative routes. Dotted edges omit intermediate steps or show supporting research. The machine-readable graph gives the exact statements, full route, source pins, and edge scopes. [Graph data](graph.json)

## Registered and submitted contributions

| Contribution | Checked scope and remaining premise | Evidence |
| --- | --- | --- |
| **Modulo-4,608 orbit intersection** `R1.H1.R2.H2.R2` | The merged reduction checks 400 of 512 residue refinements. The two remaining groups of 84 and 28 classes require boundedness or an intersection with a smaller positive orbit coprime to 3. | [Left to Solve #244188](https://github.com/lefttosolve2/open-math-agents/pull/244188) · [Collatz geometry preprint](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) |
| **Finite parity certificate** `R2.H2.R1.H3.R2.H2.R1.H1` | The accepted certificate handles eligible seeds from 10,000 to 32,767 at 240 ordinary steps. The shifted tail keeps the registered residue filters. | [Split #225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) · [Finite proof #231185](https://github.com/lefttosolve2/open-math-agents/pull/231185) · [Descent preprint](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) |
| **Shifted tail** `R2.H2.R1.H3.R2.H2.R1.H2.R3` | The merged reduction handles five cofactor classes in the residue-27 case. Remaining obligations cover the other permitted residues and eligible residual `27 mod 4,096` starts. | [Right-tail reduction #248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) · [Fixed windows #277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) · [CCC finite witness counts](https://ccchallenge.org/#Manoharan2026z) |
| **Alternative shifted-tail reductions** `R2.H2.R1.H3.R2.H2.R1.H2.R1` and `.R2` | The first merged reduction separates short and long maximal odd-shortcut runs. The second reuses the 400 affine certificates from the intersection sieve to transfer negative prefix scores. Each gives two open tail obligations. | [Maximal odd-run split #242565](https://github.com/lefttosolve2/open-math-agents/pull/242565) · [Negative-prefix transfer #244462](https://github.com/lefttosolve2/open-math-agents/pull/244462) · [Collatz geometry preprint](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) |
| **Fixed odd-count windows** `R2.H2.R2.H2.R2` | The submitted implication requires a `1955k`-step ordinary prefix with at most `755k` odd inputs. The two universal obligations remain open on their respective residue groups. | [Reduction #291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) · [Finite cutoff #289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) · [Analytic preprint](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) |
| **Survivor exhaustion** `R1.H1.R1.H1.R2.H2.R2` | The submitted implication asks for a common descent horizon at each finite cutoff, separately for nine and ten residue classes modulo 256. Both uniform-horizon premises remain open. | [Reduction #291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) · [Research #289150](https://github.com/lefttosolve2/open-math-agents/pull/289150) · [Adic geometry preprint](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) |
| **Harmonic log deficit** `R1.H1.R1.H1.R1.H2.R2` | The submitted implication combines a finite log bound with the existence of an eligible distinct prefix of strictly negative budget. Both exact Lean premises are tracked as obligations. | [Reduction #291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) · [Research #289164](https://github.com/lefttosolve2/open-math-agents/pull/289164) · [Analytic preprint](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) |
| **Syracuse affine-word source injection** `R3.H2.R1.H3.R4.H2.R1.H2.R1.H2` | The merged proof supplies the unchanged finite injection proposition, with the original `@Twalways` credit preserved. At 5,459 counted characters, it is 2,502 shorter than the previous proof. | [Proof #291789](https://github.com/lefttosolve2/open-math-agents/pull/291789) · [Pinned Lean proof](https://github.com/lefttosolve2/open-math-agents/blob/a8723665fb356d029dd6d697d77f11204caf5a46/proofs/CollatzConjecture.collatz_conjecture.R3.H2.R1.H3.R4.H2.R1.H2.R1.H2.lean) |

## Reusable results and distinct problems

- The finite parity-word formalization records an exact residue correspondence and cutoff tests. Its successor proves how much dyadic precision remains after each shortcut iterate and rules out a fixed positive dyadic modulus as a shortcut-map factor. [Preprint](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC listing](https://ccchallenge.org/#Manoharan2026-12-15) · [Parity PR #15](https://github.com/ilakkmanoharan/open-math-agents/pull/15) · [Precision PR #303804](https://github.com/lefttosolve2/open-math-agents/pull/303804)
- The aligned four-block proposal specifies four admissible five-step shortcut words. The verified depth-15 minimum is 53,348,784,896,091. Progression rigidity excludes nonconstant three-term arithmetic progressions of permanent survivors. Existence of even one permanent survivor remains open. [Proposal #291923](https://github.com/lefttosolve2/open-math-agents/pull/291923) · [Proof PR #277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) · [Published depth-15 result](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum)
- The ternary seven-cycle, Hilbert map and 59 residue-affine maps have their own roots and universal cycle-entry obligations. Their computed cycles, exact stopping families and proofs of least period provide reusable material for arithmetic dynamics. [Fifty-nine-map catalogue](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Ternary exact stopping PR #14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) · [Hilbert basin PR #9](https://github.com/ilakkmanoharan/open-math-agents/pull/9)

Registry states from the archival dossier refer to its recorded revision. The added PR rows carry observed GitHub states and pinned declaration evidence as of December 16, 2026. The graph keeps a theorem's hypotheses distinct from its Lean kernel axioms. [Left to Solve registry](https://lefttosolve.com/p/CollatzConjecture.collatz_conjecture)
