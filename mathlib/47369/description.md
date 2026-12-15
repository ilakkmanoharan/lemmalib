Add two exact ordinary-Collatz theorems from Left to Solve #278116. The initial factorization `x + 1 = 2^r * u` with odd `u` specifies the parities through the first `r` two-step pairs. Together with `3^r * u = 2^s * v + 1`, the factorization gives endpoint `v` at ordinary time `2*r+s`. The proof separates the paired odd run from the final halving run. The universal block-descent hypothesis remains open. [Left to Solve #278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) · [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) · [Diff adding only the halving-block module](https://github.com/ilakkmanoharan/mathlib4/compare/collatz-archive-parity-certificate...collatz-archive-halving-blocks)

---

- [x] depends on: #47367

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

GitHub Codespaces built `Archive.Collatz.HalvingBlocks` with Lean 4.37.0-rc2 against the revised certificate and checked both exact original theorem statements. Each reports `[propext, Classical.choice, Quot.sound]`.

OpenAI Codex adapted my checked proofs to the Archive and Mathlib's iterate API, wrote the companion audit, ran the Codespaces checks, and drafted this description. I reviewed the statement and proof.