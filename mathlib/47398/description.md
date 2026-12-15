Formalizes the initial basin in Section 4.1 of [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures). Every positive starting value below 8^18 − 15 enters the designated cycle 1 → 3 → 8 → 1. This proves the strict interval. The boundary certificate at the next seed is recorded separately in [research PR #9](https://github.com/ilakkmanoharan/open-math-agents/pull/9). [Original Left to Solve catalogue proposal #273327](https://github.com/lefttosolve2/open-math-agents/pull/273327) · [Exact Left to Solve catalogue-rule replay in research fork #13](https://github.com/ilakkmanoharan/open-math-agents/pull/13)

The proof uses the shifted block variable n + 15, reduces the possible exponents to 0 through 17, and applies strong induction using strict descent of the block endpoint. The patch adds a self-contained Archive module and its aggregate import.

GitHub Codespaces compiled the exact module with warnings treated as errors on Mathlib bbe0293c6cf7eabb60e77dc00eca90bfa2983483 and Lean 4.37.0-rc2. A separate importing file checked the exported basin theorem and reports propext, Classical.choice, and Quot.sound.

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

🤖 OpenAI Codex translated the published argument into Lean, adapted it for the Archive, ran the Codespaces verification, and drafted this description. Ilakkuvaselvi Manoharan confirmed she understands the submitted proofs and can explain them.
