# P versus NP — historical GPU splitting and residual-cache certificates

**Source and authorship.** Research credit as stated in the original research notes: Ilakkuvaselvi Manoharan (ORCID https://orcid.org/0009-0008-8073-5416), independent researcher; original private draft [LemmaPilot PR #3](https://github.com/ilakkmanoharan/LemmaPilot/pull/3), submitted by `ilakkmanoharan`. AI-assisted research/formalization; OpenAI assisted with this replay and archival reconciliation. The original notes are dated December 5–6, 2026. Immutable source snapshot `8a99883ad1baa5fee1dd0e2fd0b37ee9bd3b84d2` (December 6, 2026, 20:13:28 UTC); the snapshot's Git metadata credits a separate Git author for the claim-register commit, not a determination of individual mathematical authorship. No claim of exclusive human authorship, no new license grant inferred from publication.

This owner-authorized public archive preserves ten exact Lean research modules and sixteen exact imported dependency modules, in their original relative paths. The historical PR body reported Lean 4.33.1 at trust zero, covering the padded 3-CNF fixture, clause count and exhaustive-splitting worker-round lower bound with no `sorryAx`. Original research notes also describe restricted cache, renaming, pigeonhole and Tseitin results. The original check scripts are included unchanged as historical materials. No raw CI logs, private benchmark data, simulator runs, sealed holdouts or credentials are included.

## Fresh exact-source verification

- Toolchain: Lean 4.33.1, release commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`, `--trust=0`; imports are Lean Std and the archived source modules.
- Independent private replay commit `2fef6da6ab45e41dce8953f77a8a20e48df07d75` (audit-only changes; no proof changes).
- [Successful checker job](https://github.com/ilakkmanoharan/LemmaPilot/actions/runs/51910786314/job/160495338809), 2026-12-26 06:43:52 UTC (00:43:52 America/Chicago). All 26 file blob identities matched. Lean checked all 26 files; the exact 188 distinct named axiom reports (48 harness declarations and 140 imported dependency declarations) were checked against `propext`, `Classical.choice`, `Quot.sound` only. No `sorryAx` or nonapproved axioms in these reports.
- Actual final output: `PASS exact private historical source, Lean checks and allowed-axiom audit: 188 named declarations`.
- [First replay](https://github.com/ilakkmanoharan/LemmaPilot/actions/runs/51910524913/job/160494513554) compiled the same sources, but the audit wrapper failed solely on unqualified names and wrapped axiom-report lines. The second replay corrected the audit parser and fully qualified expected declaration names without changing any Lean source. This was not a Lean error or an HTTP 429.
- `SOURCE-BLOBS.tsv`: exact Git blob identities, not merely filenames. `AUDITED-DECLARATIONS.txt` and `AXIOMS.tsv`: sanitized exact declaration/axiom results, with no raw logs. `replay.sh`: portable variant of the successful audit script; invoke `bash replay.sh` from this archive with Lean 4.33.1 installed. The variant only changes archive-relative paths and success-label wording; the private job is the verified run.

## Mathematical scope

The results formalize fixture unsatisfiability and clause counts, exponential explicit full-expansion workloads, conditional residual-cache accounting, policy-specific key lower bounds and renaming effects, width-three core replacement, odd Tseitin and charge-collision facts, and conditional forest-rank/fiber/nullity counting. They do not establish a universal polynomial-time algorithm or general lower bound for all SAT algorithms. P versus NP remains open.

The earlier public manuscript and claim register are linked here for context, not to assert independent review or a newly accepted paper:
- https://sci-layer.vercel.app/articles/lemmapilot-p-versus-np-research
- https://sci-layer.vercel.app/articles/lemmapilot-pnp-claim-register
- https://sci-layer.vercel.app/articles/high-girth-tseitin-cache

**Publication scope:** this is a public research archive and standalone Lean certificate replay, not an official LeftToSolve submission, not an upstream acceptance, and not a resolution of P versus NP. The official LeftToSolve rejection blocker remains separate.
