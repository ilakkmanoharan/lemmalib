# The initial basin of the Hilbert octant map

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

For every positive seed strictly below `8^18 - 15`, iteration of the published Hilbert octant rule enters the cycle `1 → 3 → 8 → 1`. The [published proof](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) treats the whole strict interval. The earlier [boundary PR #9](https://github.com/ilakkmanoharan/open-math-agents/pull/9) records that paper argument and formally checks the separate boundary seed. This contribution formalizes the strict interval itself.

## Proof

Write the shifted starting value as $n+15=8^ku$ with $u$ positive and not divisible by eight. After $k$ growing steps the shifted value is $9^ku$. If $s=u mod  8$, the next division, with a rounding step where needed, gives shifted value $(9^ku+112-s)/8$.

Below the boundary the exponent $k$ is at most 17. The cases $k=0$ and $k=1$ give a decrease for $n>1$ directly. For `2 ≤ k ≤ 17`, the proof checks the finite inequalities $9^k+111<8^{k+1}$ using kernel reduction. Multiplying the comparison by `u ≥ 1` proves a strict decrease after the block return. Since every step preserves positivity on positive inputs, strong induction reduces the claim to seed 1.

[Module](HilbertOctantBasin.lean) · [Exact match to rule 30 in the published Lean catalogue](HilbertOctantCatalogueAudit.lean) · [Underlying catalogue proposal #273327](https://github.com/lefttosolve2/open-math-agents/pull/273327)

## Verification

GitHub Codespaces ran Lean 4.33.1 with warnings as errors at the Left to Solve Formal Conjectures pin 9097e2f90e66d2f6244209cb1c07f7120d17ec53 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474. Compile [the pinned Fractal59.lean](https://github.com/ilakkmanoharan/SciLayer/blob/ce7bda42ac3a58215bc873d59582a1e3433f8ed6/content/articles/fifty-nine-fractal-cycle-entry-conjectures/Formal/Fractal59.lean) and the basin module in the same directory as the catalogue audit. After exporting that directory on LEAN_PATH, check the audit:

    lean -DwarningAsError=true -o Fractal59.olean Fractal59.lean
    lean -DwarningAsError=true -o HilbertOctantBasin.olean HilbertOctantBasin.lean
    lean -DwarningAsError=true HilbertOctantCatalogueAudit.lean

The exact catalogue theorem reports propext and Quot.sound. [Pinned audit transcript](AXIOMS.txt)

The universal conjecture is still open. This is a research proof packet linked to a pending parent catalogue proposal.

OpenAI Codex formalized the published interval proof, checked the source match and axioms in Codespaces, and drafted this record. Ilakkuvaselvi Manoharan supplied the published mathematics and confirmed she can explain submitted proofs.
