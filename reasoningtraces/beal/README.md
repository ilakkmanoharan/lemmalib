# Beal dependencies

[Modular source, papers, PRs, and dependencies](../modular/)

Research contributions by **Ilakkuvaselvi Manoharan**, Independent Researcher, Naperville, Illinois, USA. [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

The library's root requires a common prime divisor of positive bases `a`, `b`, `c` whenever `a^x + b^y = c^z` with `x`, `y`, `z > 2`. The root remains unresolved within LemmaLib. The registry ID is `BealConjecture.beal_conjecture`. The pinned upstream Lean proposition is `BealConjecture.bealConjecture`. [Registered target](https://lefttosolve.com/p/BealConjecture.beal_conjecture) · [Pinned Formal Conjectures source](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/Wikipedia/BealConjecture.lean)

```mermaid
flowchart LR
    div["Admissible divisor: 4 or an odd prime"] --> norm["Checked normalization and gcd interface"]
    cop["Common prime and pairwise coprimality lemmas"] --> norm
    norm --> assembly["beal_of_signature_branches"]
    repeat["Repeated exponent family"] --> assembly
    four["Distinct exponents with a fourth power"] --> assembly
    odd["Three distinct odd primes"] --> assembly
    assembly -->|all three branch inputs required| root["Exact Beal target · open in LemmaLib"]
    h1["Even fourth-power base · exclusion open"] --> mod16["#291799 · modulo-16 reduction"]
    h2["Even first summand base · exclusion open"] --> mod16
    h3["Even second summand base · exclusion open"] --> mod16
    mod16 -.->|one restricted right-fourth branch| four
    mod5["#248456 · checked mod-5 replacement"] -.->|quartic residue contribution| four
    inp["Quartic–square exclusion · published input"] --> bridge["Checked bridge to quartic-pair exclusion"]
    bridge -.->|applies within the cited signatures| four
    filter["Finite residue filters · 3,5,11"] -.->|necessary residue conditions| odd
```

Solid edges mark Lean usage or an explicit premise of a reduction. Dotted edges show scoped contributions to a broader family. The backing graph retains the older registry path as a dated snapshot, the available exact Lean propositions, and the distinction between a checked reduction and an exclusion proved under its premises. [Graph data](graph.json)

Andrew Sutherland independently checked OpenAI’s external Lean proof of the Beal statement used by Formal Conjectures. The Beal build covered 924 repository modules under Lean 4.34.1 at `d8a83e95f278`. The checked theorem depends on `propext`, `Classical.choice`, and `Quot.sound`. This graph records Manoharan’s separate normalization and local contributions. [Independent verification](https://math.mit.edu/~drew/beal/) · [OpenAI proof scope](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/docs/385.md)

## Reusable contributions

| Component | Statement and scope | Evidence |
| --- | --- | --- |
| **Normalization** `BealResearch.normalized_beal_iff` | Replace each exponent by a divisor equal to 4 or an odd prime and absorb the quotient into its base. Common prime divisors pass back to the original bases. | [Primitive Normalization and Branch Interfaces](https://sci-layer.vercel.app/articles/beal-normalization-and-branch-interfaces) |
| **Primitive formulation** `BealResearch.primitive_exclusion_iff_beal` | Excluding positive pairwise-coprime solutions to the normalized equation is equivalent to the exact conjecture. | [Normalization paper](https://sci-layer.vercel.app/articles/beal-normalization-and-branch-interfaces) |
| **Branch assembly** `BealResearch.beal_of_signature_branches` | Given an exclusion for each of the repeated, distinct-with-fourth and distinct-odd-prime families, conclude the exact Beal proposition. The component supplies the assembly under those three premises. | [Normalization paper](https://sci-layer.vercel.app/articles/beal-normalization-and-branch-interfaces) |
| **Mod-5 quartic proof** `BealConjecture.beal_conjecture.R1.H2.R1.H1.R1.H2` | The 413-character proof replaces the 436-character baseline under the registry's length checker. The original credit to `@njridings` is retained. The local mod-13 candidate is a separate result. | [Merged Left to Solve #248456](https://github.com/lefttosolve2/open-math-agents/pull/248456) · [Local Residue Certificates](https://sci-layer.vercel.app/articles/beal-local-residue-certificates) |
| **Three mod-16 children** `BealConjecture.beal_conjecture.R1.H2.R2.H1.R1.H2.R1.H1.R1` | In the `a^p + b^q = w^4` branch for odd primes `p ≤ q`, split into the even-`w`, even-`a`, and even-`b` cases with their forced residues. The exact Lean reduction was merged. Each child still requires an exclusion under its full assumptions. | [Merged Left to Solve #291799](https://github.com/lefttosolve2/open-math-agents/pull/291799) · [Pinned Lean source](https://github.com/lefttosolve2/open-math-agents/blob/cb00cb6bdcc9cbf177526b42c837dad2ce459191/reductions/BealConjecture.beal_conjecture.R1.H2.R2.H1.R1.H2.R1.H1.R1.lean) · [Residue paper](https://sci-layer.vercel.app/articles/beal-local-residue-certificates) |
| **Finite sieve limits** `BealResearch.signature_3_5_11_all_placements_pass_combined_sieve` | For all three placements of `(3,5,11)`, there are primitive unit-residue witnesses modulo `16 × 31 × 67`. The equation over the positive integers imposes additional constraints. | [Residue paper](https://sci-layer.vercel.app/articles/beal-local-residue-certificates) |

The registered mod-16 reduction uses `propext` and `Quot.sound` according to its Lean 4.33.1 replay. Its three child hypotheses are mathematical inputs with their exact Lean definitions in the graph. [Left to Solve #291799](https://github.com/lefttosolve2/open-math-agents/pull/291799)

The published quartic–square theorem can supply the input to the checked quartic-pair bridge. Integration of the underlying theorem into the corresponding checker leaves is a separate proof task. The literature bridges and archived Left to Solve frontier include their own scope and provenance. [Bennett, Ellenberg and Ng](https://doi.org/10.1142/S1793042110002971) · [Left to Solve frontier](https://wiki.lefttosolve.com/api/frontier/BealConjecture.beal_conjecture)
