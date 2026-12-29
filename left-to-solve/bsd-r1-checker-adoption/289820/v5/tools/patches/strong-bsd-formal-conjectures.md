# Strong BSD statement repair — maintainer review artifact

Refs lefttosolve2/open-math-agents#13620 and #274551. This is the exact one-file change merged as [Formal Conjectures #10342](https://github.com/google-deepmind/formal-conjectures/pull/10342) on 15 December 2026, authored by Ilakkuvaselvi Manoharan, adapting [@pdxred's patch and dependency audit](https://github.com/google-deepmind/formal-conjectures/issues/8549#issuecomment-7242381754). AI assistance: OpenAI Codex.

- Upstream merge: `6d4b1f312c615f635929deee443bc13ca01d6110`.
- Active checker pin observed December 25: `9097e2f90e66d2f6244209cb1c07f7120d17ec53`.
- Exact isolated backport: `4c1cb4e5e15099d579130b98551a6d0881e527ee` ([source](https://github.com/ilakkmanoharan/formal-conjectures/commit/4c1cb4e5e15099d579130b98551a6d0881e527ee)).
- Portable patch: [strong-bsd-formal-conjectures.patch](strong-bsd-formal-conjectures.patch), SHA-256 `dca8b54459f6017f2aa616625ffe9652fd462a3ef08bc316aacb25ff1ef3690d`.

## Verification and scope

On December 25, the merged upstream PR diff was compared to the backport diff and found identical. In an isolated temporary Git checkout containing the exact pinned BSD source blob `9c1c0a9bf5908906c7c09008c25f79b15e4d378d`, `git apply --check` passed, and applying the patch produced byte-identical backport blob `8ed48a2c64f7361285e96234f70067517d88ad5d`. The existing audit script passed `bash -n`.

The [earlier local Lean 4.33.1 audit](https://github.com/lefttosolve2/open-math-agents/pull/289820#issuecomment-7900476087) reports only `propext, Classical.choice, Quot.sound` for all four weak/strong BSD statement types at the exact backport commit. The [official rejected reduction log](https://github.com/lefttosolve2/open-math-agents/actions/runs/51606076976/job/159506389577) at the active pin reports `sorryAx`. No fresh full Lean build, global catalogue regeneration, or successful official reduction replay is claimed for today's patch transfer.

## Proposed adoption (maintainer decision)

1. Choose an official compatible upstream revision containing #10342 or explicitly approve the exact one-file backport. The patch attachment is inert; nothing applies it to the production checker.
2. In a clean checkout of the chosen candidate, build the BSD module and run `bash tools/check-strong-bsd-pin.sh /path/to/formal-conjectures <candidate-commit>`. Preserve the exact-revision check and the existing allowed-axiom policy.
3. Regenerate the catalogue and packed statement sources against the approved dependency and run repository checks, checking any existing BSD proofs/reductions that depend on the changed signatures.
4. Replay the exact registered reduction #274551 under that approved pin. Address any actual Lean errors and require an official accepted verdict before claiming proof acceptance.

No current pin, checker trust policy or registered proof has been modified. This is an infrastructure review proposal, not a proof of Strong BSD. Please advise whether a compatible upstream update or the reviewed backport is preferred, and whether the rejected draft #274551 should be closed pending adoption.
