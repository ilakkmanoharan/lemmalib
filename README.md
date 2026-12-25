# LemmaLib

[Browse the research PR version graph](research/pr-versions/README.md).

[Browse the 112 Universe as Computation research records](reasoningtraces/universe-as-computation/).

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

A catalogue and Lean library for mathematical contributions by Ilakkuvaselvi Manoharan. Each reduction, explicit hypothesis, and proof has its own scope and evidence. Multiple appearances of the same mathematics in a paper, repository, or registry are linked as provenance.

| Browse | Contents |
| --- | --- |
| [Lean](lean/) | Independently replayable packages, historical source, and declaration-level evidence |
| [Papers](papers/) | Author publications by concept, with venue records, PDFs where available, and associated PRs |
| [Reasoning traces](reasoningtraces/) | Authored proof outlines, dependency graphs, and open obligations |
| [Modular Collatz and Beal](reasoningtraces/modular/) | 522 reusable Lean modules with paper and PR provenance and verified declaration reports |
| [Pull requests](reasoningtraces/pull-requests/) | Left to Solve, Mathlib, Tau Ceti, LemmaPilot, and the backup inventory |
| [Progress](reasoningtraces/progress.md) | Explicit milestone denominators and exact conjecture status |

Start with [Collatz](reasoningtraces/collatz/), [Beal](reasoningtraces/beal/), [SAT and complexity](reasoningtraces/sat-and-complexity/), or [tensor geometry](reasoningtraces/tensor-geometry/).

## Reuse and verification

- **Reduction.** State the target and each required hypothesis. A checked implication can have unresolved premises.
- **Hypothesis.** Give the exact statement, eligible scope, and the reduction that uses it. Record proposed axioms explicitly as assumptions.
- **Proof.** Cite the declaration, source file, project pin, Lean toolchain, and kernel axiom report. Finite checks give credit for the exact finite statement they certify.
- **Publication and review.** Cite the author’s paper and source PRs. Venue screening, upstream merge, checker acceptance, and kernel verification record separate events.

Use the [citation metadata](CITATION.cff) for LemmaLib and cite the original record for an individual result. Original work and any applicable coauthor credits or source-specific licenses travel with the material. OpenAI ChatGPT and Codex assisted with parts of the research and formalization. Consult each source for its disclosure.

The dated [Left to Solve](left-to-solve/README.md) and [Mathlib](mathlib/README.md) archives preserve submissions and historical receipts. The [dated archive landing page](archive-readme-2026-12-15.md) and [archive checksums](SHA256SUMS) preserve the December 15 snapshot. LemmaPilot and LemmaPilot-backup are collaborator archives. Their recorded links identify provenance. The layout takes inspiration from [OpenAI’s math repository](https://github.com/openai/math).

### Verified Yang–Mills reduction proofs (2026-12-25)

[Public exact Lean proof source and checker evidence](research/yang-mills-h2-verified-2026-12-25/README.md) — YM-32 and YM-33 (two conditional H2 implications), plus six audited supporting files. Not a claim of Yang–Mills existence or mass gap.
