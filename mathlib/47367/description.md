Add an Archive formalization of the exact finite result checked in Left to Solve #231185. For starts `10000 ≤ n < 32768` satisfying the stated residue filters, at least 148 of the first 240 ordinary Collatz inputs are even. The kernel checks the selected residues in each block of 1024 starts, and a separate audit checks the literal registered `H1` statement. [Merged finite proof](https://github.com/lefttosolve2/open-math-agents/pull/231185) · [Registered reduction](https://github.com/lefttosolve2/open-math-agents/pull/225197)

[The Collatz Research Record, finite 240-step certificate](https://sci-layer.vercel.app/articles/collatz-research-record) · [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent)

---

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

GitHub Codespaces built `Archive.Collatz.ParityCertificate` with Lean 4.37.0-rc2 in 27 seconds. The kernel report is `[propext, Classical.choice, Quot.sound]`.

OpenAI Codex ported my checked proof to the Archive, optimized the finite enumeration, wrote the literal-statement audit, ran the Codespaces checks, and drafted this description. I reviewed the port and proof.