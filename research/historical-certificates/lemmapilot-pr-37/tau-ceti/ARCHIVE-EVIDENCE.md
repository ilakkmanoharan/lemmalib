# Tau Ceti native proof candidates — historical verification archive

Published 2026-12-25 (America/Chicago) from the exact source and verification notes in [LemmaPilot PR #37](https://github.com/ilakkmanoharan/LemmaPilot/pull/37), private source revision `ed8a8c9aab4f0a76b3b3a5df16daa90086ce3193`. Paths originally under `activity/left-to-solve-prs/evidence/2026-12-15-followup/tau-ceti/`. This is a public research archive, not an official submission or a fresh Lean run.

Research: Ilakkuvaselvi Manoharan, [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416). OpenAI Codex assisted with porting, formalization and verification as specified in the original notes. Original source author/copyright headers are retained (including The Tau Ceti contributors). The native source is under Apache-2.0, see LICENSE; no change of license or sole-credit claim. The underlying results use existing mathematical and library work, including Bang–Zsigmondy.

## Scope and historical verdict

- [CNF restriction boundary](CNF-VERIFICATION.md): `TauCeti.Propositional.CNF.restrict_eq_of_agree_on_boundary`, plus four finite examples. Historical focused build: 1,702 jobs passed.
- [Finite circle escape](CIRCLE-VERIFICATION.md): `AddCircle.exists_le_norm_pow_nsmul_of_le`, under the stated positivity, radius and multiplier assumptions; not the unrestricted Lonely Runner hypothesis.
- [Prime-power divisor sum](H3-VERIFICATION.md): `TauCeti.exists_odd_prime_dvd_sigma_prime_pow_ge`, historical focused build: 6,070 jobs passed. An existing official batch [LeftToSolve #298592](https://github.com/lefttosolve2/open-math-agents/pull/298592) credits its own contributors.
- [Generalized geometric sum](geometric-sum-revision/VERIFICATION.md): `TauCeti.exists_prime_orderOf_eq_and_dvd_geom_sum` and the generalized version of the divisor-sum theorem, with the documented three example checks. Historical focused build: 6,070 jobs passed.

The original notes report dependency audits of the named theorems using only `propext`, `Classical.choice`, and `Quot.sound`. Historical exact source hashes match the notes; the archive audit did not rerun Lean, recheck every import at today's head, or establish an official LeftToSolve verdict for these native candidates.

Original pins: Lean 4.37.0-rc2 (`97c12b4b3a30da846df0acb6ea9bedffa21428ea`), Mathlib `a7bad5ae42e320dcf36ebf887120108d5239c727`. Tau Ceti `c3634970602cfda496efbee292a0eebe0784534c` for the CNF and original H3; the circle file was checked against the same Lean/Mathlib as its note specifies; the generalized revision uses Tau Ceti `9344511afb6d204327e2433f80dda28741d554a7`. Use the commands in the respective original verification notes in the pinned projects. The two files named PrimePowerDivisorSum.lean represent alternative native versions; do not import both as a single module.

## Exact source provenance

Computed SHA-256 matched all six original recorded hashes. Git blob IDs are the exact private snapshot blobs.

```text
CheckRestrictionBoundary.lean
  blob 1317e84dd3ba94e1eb3aa4523126b3608f1a978d
  sha256 a106aaa0235b390e8b969a3d0a097e47c845f5a5ec7dd8e5ef12c2585885db3e
OrbitEscape.lean
  blob eedc0ba56d93a43a6ae29a39c22f8afea08a6133
  sha256 65ddf3aff11afbbfa60a8a4205a46a69ec7678709c3ed2341f567ebee9317282
PrimePowerDivisorSum.lean
  blob e04d9bbc0f50947f317579529d2fe200db4e36cf
  sha256 2eb3343b9a12a7d202c9dbbb91aed1299e078a182a4432c5f30360ff53ec290c
RestrictionBoundary.lean
  blob 07f4bc8ba1c8daac1b3f25e129116b1884479dc1
  sha256 d414cc7407bf295f0f7dd2b88f4b131a4c802e040435d607f522e9ac2efab8f7
geometric-sum-revision/AuditPrimePowerDivisorSum.lean
  blob 61078982583476587f17b14fc323f17b1c8db9cf
  sha256 54ede059b2cfee4fc4246d2fb0907843dea86d886f86dd1deef245fed5eebfa8
geometric-sum-revision/PrimePowerDivisorSum.lean
  blob 42a663e0082d95a62561e59cb63bfdfd2254c820
  sha256 93ba80768cea922cdb451fa219da2c62f1f75e824f4900a39786c5ea50b69adf
```

## Venue scope as checked on 2026-12-25

[Tau Ceti roadmap #6528](https://github.com/TauCetiProject/TauCetiRoadmap/pull/6528) and [#6541](https://github.com/TauCetiProject/TauCetiRoadmap/pull/6541) remain open, not merged; [#6543](https://github.com/TauCetiProject/TauCetiRoadmap/pull/6543) was closed unmerged on scope grounds. The archive does not reopen or duplicate these submissions. No reviewer approval, unconditional open-problem solution, or new official eligibility is claimed.

Only native source, original concise verification notes and upstream license are included; raw logs, secrets, and unrelated evidence are excluded.
