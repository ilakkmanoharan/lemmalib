# Original synchronized Collatz quota certificate

Research by Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416), with OpenAI Codex assistance as recorded in the original source and research PR. Archive reconciliation: December 25, 2026.

- [Original private LemmaPilot PR #35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35), head `dd3edf22338ca5f917c9d289442b20c1046748cf`.
- [Earlier public owner-fork PR #14](https://github.com/ilakkmanoharan/open-math-agents/pull/14), head `648fc1f092d01e396cb4641ff25856ae2d578daa`.
- All five source-and-document blobs match between those two revisions. LemmaLib already contains the modularized source; this directory preserves the original monolithic source whose SHA-256 is identified in the historical axiom report.
- Original Lean 4.33.1 Codespaces check dated December 15, 2026 documented eight declarations, each depending only on propext and Quot.sound. The computed SHA-256 of original Solution.lean exactly matches the recorded value: `9eab7b50a27526ec42f0a3895f966bf126dd615517132c7a2ce590d492a1288f`.
- Exact source blobs:

- `d82be7b3a342171167c45d99e4e2a7d0706ad225` — [AXIOMS.txt](AXIOMS.txt)
- `e66ad9666839857c068b5fd11c9d60dffcb338c6` — [Audit.lean](Audit.lean)
- `4f763c2a869c4319a782f664e7df24a7afebe421` — [RESEARCH.md](RESEARCH.md)
- `a3b476775ae9a71eda395f95594d877bb9b9600f` — [Solution.lean](Solution.lean)
- `a8afa7d1b02d96f0671eba854a8dc4b416beb473` — [lean-toolchain](lean-toolchain)

Reproduce the original check with the commands in [AXIOMS.txt](AXIOMS.txt); see [RESEARCH.md](RESEARCH.md) for precise scope. No fresh replay is claimed. The theorem concerns the explicitly generated family, not every positive Collatz seed. The histogram discussion also includes paper-level counting arguments. No new official submission is made.
