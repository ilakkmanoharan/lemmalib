This Archive module certifies that the shortcut orbit of `27 + 4096*q` has positive parity credit by time 16 exactly when `q % 16` is one of `4, 5, 9, 11, 13`. It also classifies the odd counts at time 16. The certificate covers the stated finite window.

From the contributor's proof review: “Replacing \(q\) with \(q \bmod 16\) changes the starting value by a multiple of \(4096 \times 16 = 2^{16}\). The first 16 shortcut parities depend only on the starting value modulo \(2^{16}\), so they remain unchanged.” Lean checks the 16 representatives by kernel decision. [Finite Wave Damping and Parity Certificates for Collatz, Theorem 2](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) · [Finite Parity Witness Counts](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) · [Original Left to Solve PR #277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) · [Terras, parity classes](https://doi.org/10.4064/aa-30-3-241-252)

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

GitHub Codespaces built `Archive.Collatz.Residue27Window` with Lean 4.37.0-rc2 and checked both original statements. The kernel report for each certificate is `[propext, Classical.choice, Quot.sound]`.

AI disclosure. OpenAI Codex adapted the source Lean proof to the Archive, wrote and ran the replay audit in Codespaces, and drafted this description. The contributor reviewed the proof and supplied the quoted explanation.
