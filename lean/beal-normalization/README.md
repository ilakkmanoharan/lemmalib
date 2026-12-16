# Primitive normalization and branch interfaces for the Beal conjecture

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

`BealPieces` formalizes primitive normalization and conditional assembly by exponent family against the pinned Beal statement. `DiophantineBridges` expresses interfaces for applying external signed and equal-exponent theorems, with the relevant premises in the Lean statements. The branches retained as assumptions are open obligations of the LemmaLib assembly. [Pinned public sources](source-provenance.json) · [Paper](https://sci-layer.vercel.app/articles/beal-normalization-and-branch-interfaces) · [Zenodo version 1](https://doi.org/10.5281/zenodo.25076495) · [Related Left to Solve reduction #291799](https://github.com/lefttosolve2/open-math-agents/pull/291799)

Andrew Sutherland's December 15 report records independent checks of the external OpenAI proof of the full Formal Conjectures Beal statement. [MIT verification report](https://math.mit.edu/~drew/beal/)

Run `lake update` and `lake build` in GitHub Codespaces. The paper's [replay script](check_normalization.sh) also supports the `exact-definition` mode, which extracts the target statement from the pinned Formal Conjectures source and prints its theorems' axiom results. Run `bash check_normalization.sh exact-definition /path/to/formal-conjectures` with a separate Formal Conjectures checkout at the pin and its Mathlib artifacts installed.
