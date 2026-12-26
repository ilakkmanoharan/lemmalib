# Pinned Cook–Levin verifier-adapter archive — historical checked supporting results

Research: Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416), with AI-assisted Lean development. This is an archival publication of the original proof modules and reproduction harness, not a new claim or an official LeftToSolve submission.

## Original evidence and audit

- Recorded historical check: December 5, 2026, Lean 4.33.1 at trust level zero; Formal Conjectures revision `9097e2f90e66d2f6244209cb1c07f7120d17ec53`.
- Original end-to-end verifier-transport evidence: [LemmaPilot PR #2](https://github.com/ilakkmanoharan/LemmaPilot/pull/2), [recorded source revision 85c36f2729cc35a6ebb7be4f2000740b2af8dd76](https://github.com/ilakkmanoharan/LemmaPilot/commit/85c36f2729cc35a6ebb7be4f2000740b2af8dd76).
- The December 5 record and original [README](README.md) report that inspected declarations checked and depended only on `propext`, `Classical.choice`, and `Quot.sound`. The original harness rejects `sorryAx` and declarations using sorry. The original raw checker output was not recovered for this archive audit; there is no fresh kernel replay or claim of a current official checker verdict.
- On December 25, 2026, the archive audit compared each of the 14 package files at the recorded source revision to private PR #2 head `5388d34cf96370c2911d8093d98319348fc2c812`: all Git blob hashes matched. The nine Lean files contain 30 explicit axiom-print commands; no sorry/admit or explicit axiom declaration was found in those files.
- Earlier public supporting record [LeftToSolve PR #251062](https://github.com/lefttosolve2/open-math-agents/pull/251062) (closed; not a proof-checker submission). The exact SAT modules are separately archived in [LemmaLib's SAT results catalogue](../sat-resolution-replay/VERIFIED-RESULTS.md). This directory preserves the companion bridge sources, including the exact dependency compatibility patches.

## Scope and attribution

The verified verifier adapter transports the original tagged input while enforcing the witness bound. The conditional equality theorem retains a polynomial-time dense-tableau-to-width-three output conversion and a polynomial-time 3-SAT decider as premises. P versus NP remains open. The stored package does not replace the external dependencies.

The reproduction script uses the pinned third-party sources identified in the original README. Joshua Tan's proof and the LeanMillenniumPrizeProblems encoding model are Apache-2.0 licensed; both exact upstream license texts are preserved or linked below. The included two compatibility patches are adaptations, not original proofs of those external results. AItoBit's P-in-NP proof is an external pinned dependency, not redistributed here. No claim of independent ownership over the external material is made.

- [Joshua Tan's original Apache-2.0 license](https://github.com/JoshuaTan42/millennium-cook-levin/blob/879c4835640119ad009abeb62ebd7a96f87eb9e8/LICENSE)
- [LeanMillenniumPrizeProblems Apache-2.0 license](https://github.com/lean-dojo/LeanMillenniumPrizeProblems/blob/603053dc267cf3efe422f438eb78098c0ececd6f/LICENSE)

## Exact original Git blobs

- `a47f041765ecd2a6af4dd66f85436a27d7bd4633` — [CommandVerifier.lean](CommandVerifier.lean)
- `81b8abd2e00a4786aa4a632f8fdc2bd0e03317b8` — [ExactBridge.lean](ExactBridge.lean)
- `8e60c61835dd348631096cb383be197f531bc935` — [GateCommand.lean](GateCommand.lean)
- `8dada3edaf50dbc082c9a125058f25def75e625a` — [LICENSE-Apache-2.0](LICENSE-Apache-2.0)
- `625e745ed99eaba2903fc753848503f580aec7c5` — [README.md](README.md)
- `b5f44d36b3324024b7df836a11373070f3b89df9` — [TableauInterop.lean](TableauInterop.lean)
- `a3a64952ac387b83146196b5f00468488bf5008f` — [TaggedWitnessGate.lean](TaggedWitnessGate.lean)
- `5546251b6473faa33e31a4b7e9ec7212437f1554` — [UnaryCompare.lean](UnaryCompare.lean)
- `373bf18d80ab5b68f46af08ea9f5c16a61510fbb` — [UnaryHorner.lean](UnaryHorner.lean)
- `77271bf85c31d9f89dac6ceaf7a7e74ced0a1b34` — [VerifierAdapter.lean](VerifierAdapter.lean)
- `dfb33e112a4c400386c0042a7b05a62c04a3f085` — [WitnessGate.lean](WitnessGate.lean)
- `21210ad9bae2c8f4c03fe53c55c83c56cc57d99d` — [check.sh](check.sh)
- `19fe746cd292475536d7bb59c90562ef09f1099b` — [composition.patch](composition.patch)
- `729ff770a9b1d33972cc5576af9b504e28bb5e4a` — [tableau.patch](tableau.patch)

## Reproduction

Follow the original README with the pinned external sources and run the included `check.sh` from this directory. Historical verification is not a substitute for a new run under any different toolchain or target registry.
