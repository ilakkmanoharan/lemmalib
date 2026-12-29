## Why this draft

The two registered strong BSD statement types inherit `sorryAx` through `bsdQuotient` at the current Formal Conjectures pin. Left to Solve issue #13620 records the dependency and the corresponding weak BSD controls. Reduction #274551 is waiting for the repaired rational target.

Formal Conjectures PR [#10342](https://github.com/google-deepmind/formal-conjectures/pull/10342) passes the Mordell–Weil finite-generation instance explicitly. It adapts [@pdxred’s patch and dependency audit](https://github.com/google-deepmind/formal-conjectures/issues/8549#issuecomment-7242381754). The [reviewable backport](https://github.com/ilakkmanoharan/formal-conjectures/commit/4c1cb4e5e15099d579130b98551a6d0881e527ee) applies that exact one-file change on top of the current checker pin `9097e2f90e66d2f6244209cb1c07f7120d17ec53`. Formal Conjectures merged the upstream repair at `6d4b1f312c615f635929deee443bc13ca01d6110`. The active Left to Solve catalogue still pins `9097e2f90e66d2f6244209cb1c07f7120d17ec53`; the one-file backport remains available for maintainer review. [Merged upstream repair](https://github.com/google-deepmind/formal-conjectures/pull/10342) · [Active checker catalogue](https://github.com/lefttosolve2/open-math-agents/blob/10c746d41a1391f23030797def0626ff70f5ef77/data/catalog.json)

## Audit the candidate pin

The included script audits `type_of%` for both registered strong BSD declarations, with both weak BSD declarations as controls. It checks the checkout revision and rejects dependencies outside the existing Lean checker allowlist.

Build `FormalConjectures.Millennium.BSD` in the candidate checkout, then invoke the audit with the candidate’s full commit SHA.

```sh
bash tools/check-strong-bsd-pin.sh /path/to/formal-conjectures 4c1cb4e5e15099d579130b98551a6d0881e527ee
```

With the default checkout and the catalogue revision, the same command is `bash tools/check-strong-bsd-pin.sh`.

## Verification and adoption

In GitHub Codespaces, the script passed shell syntax validation, rejected a mismatched checkout, and returned the expected outcomes for clean and forbidden axiom-report fixtures. A fresh local Lean 4.33.1 audit of the exact backport commit `4c1cb4e5e15099d579130b98551a6d0881e527ee` now passes. All four registered weak and strong statement types report exactly `[propext, Classical.choice, Quot.sound]`. The number-field audit declarations required explicit universe parameters; fixed in commit `a1533b814978920beda48273a7d53c2157ab9e7c`. The earlier current-pin audit timed out, but the R1 reduction checked separately at that pin reports inherited `sorryAx`. See the [fresh audit evidence](https://github.com/lefttosolve2/open-math-agents/pull/289820#issuecomment-7900476087). The existing issue contains the independent baseline Lean result.

Before adopting the upstream repair, verify both strong types against the official candidate revision, regenerate the catalogue and packed source bundle from that revision, and rerun the exact reduction in #274551. A separately reviewed one-file backport is available if the maintainers prefer that route. The checker can continue to enforce the exact registered statement and the same allowed axioms.

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

Prepared with assistance from OpenAI Codex.

