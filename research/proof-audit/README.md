# LemmaPilot Proof Audit — BSD pilot
Ilakkuvaselvi Manoharan · AI-assisted engineering draft · 2026-12-21

## Scope and provenance
OpenAI family 386, rank-only BSD over Q. The upstream challenge encodes existence of a meromorphic continuation and equality of its order at 1 to the Mordell–Weil rank. It does NOT establish the general leading coefficient formula. The proof is OpenAI's; this project does not claim authorship or independent verification of it.

Source: https://github.com/openai/math/tree/25d68c071b4859f800ddbe07a3d51f37830104d2
Target: WeierstrassCurve.Affine.Rat.weakBSD
Existing review: https://github.com/lefttosolve2/open-math-agents/issues/328516
Related claim: https://github.com/lefttosolve2/open-math-agents/issues/325735
Formal Conjectures pin: https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/Millennium/BSD.lean

## Preflight
On a fresh, isolated checkout of the exact upstream commit:
```sh
git clone --no-checkout https://github.com/openai/math.git openai-math
git -C openai-math checkout --detach 25d68c071b4859f800ddbe07a3d51f37830104d2
python3 audit.py openai-math --out preflight.json
python3 -m unittest -v test_audit
```
The Python verifier checks committed blob IDs, worktree cleanliness, theorem/module names, pinned toolchain and intended allowlist. It does not execute Lean, scan the full import closure, or attest a proof. Blob IDs were obtained using GitHub's pinned contents API. Five synthetic regression tests exercise the preflight.

## Replay protocol (pending)
Use a disposable Linux environment without credentials or writable host mounts. Install pinned Lean and independently reviewed Comparator, landrun and lean4export tools following the [upstream guide](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/ComparatorChallenges/README.md). Pin exact tool versions, validate their provenance, record CPU/RAM/runtime and preserve lockfile; if dependencies cannot build, stop and log the failure. Follow the upstream guide for dependency preparation; verify the manifest remains pinned after any lake update.

From the upstream lean directory, execute the documented comparator against ComparatorChallenges/BSD.json; retain stdout, stderr, exit status, hashes and tool versions. Upstream disables nanoda for this challenge. A separate independent kernel/axiom check (e.g. compatible independent kernel export/check with nanoda) is therefore a distinct follow-up, not established by a green comparator. Check the full transitive dependency set for unexpected axioms; reject sorryAx, additional axioms and changed target statements. Test negative controls against a deliberately admitted proof and a changed proposition. Independently compare the challenge with the pinned Formal Conjectures statement, including definitions, imports and differences in Mathlib pins. A textual match is not a definitional-equality proof. Record the three statuses separately: comparator replay, independent kernel replay, and statement equivalence. Only then post the incremental evidence on the existing review thread.

## Contribution queue
- LeftToSolve: contribute a fresh reproducible independent report to #328516; avoid duplicating the existing claim.
- Formal Conjectures: inspect existing #9713 (original Euler-product asymptotic and Goldfeld theorem) and #10277 before taking new work; CLA and build required. Do not mark weak BSD solved based on this preflight.
- Mathlib: identify reusable API lemmas from actual proof dependencies, search exact statements first; submit only independently compiled, nonduplicated lemmas.
- OpenAI: repository is restricted; fork/review evidence and share via an appropriate community channel.
- Lean Zulip: ask a precise tooling question only when a real replay blocker or reproducible result exists.
- Public release: independently reviewed evidence only; never share private benchmark holdouts.
