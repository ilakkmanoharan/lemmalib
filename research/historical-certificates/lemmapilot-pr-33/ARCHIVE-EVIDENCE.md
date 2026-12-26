# Research coverage audit — LemmaPilot PR #33

Public archive, 2026-12-25 (America/Chicago). Exact original audit sources from [LemmaPilot #33](https://github.com/ilakkmanoharan/LemmaPilot/pull/33), snapshot `bd3129a99035f1ca8535f3100f5c534df99ecf63`, under `activity/research-pr-coverage/`. Research: Ilakkuvaselvi Manoharan, [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416); OpenAI Codex assisted with extraction, Lean formalization, historical verification and notes as documented individually. Prior mathematical and library contributions retain their credit (including @TheWaler for the original Erdős 590 proof). Upstream Mathlib Apache-2.0 license retained; the owner makes these audit sources available for archival and reproduction. All files are archival alternatives, not new declarations to merge into Mathlib.

## Newly archived source and historical evidence

- [Finite bounded descent](collatz-bounded-descent-review.md). `Nat.exists_le_in_final_window_of_bounded_descent` and `last_window_of_bounded_descent_replay`. The original note records two axiom audits and a successful pinned Lean 4.37.0-rc2 check. Exact source digest matches the historical audit SHA-256. The build of the patched module is separately identified by its exact digest; use the unmodified dependency for the standalone declaration, not a checkout that already defines the same name.
- [Hilbert midpoint propagation](hilbert-midpoint-propagation-review.md). Two exact declarations, checked in Lean 4.33.1 under the documented pins with warnings as errors. The SHA-256 matches the original standalone audit note.
- [Infinite independent subset extraction](erdos-verification-excerpt.md). The historical note explicitly identifies the standalone source by relative link and reports a Codespaces check and the named axiom audit. The pinned *submitted Mathlib module* SHA-256 `107bd63cb0dc56761685955bd5a455a6a8e508530c06a5c5454d276edf07bf5b` was independently matched in this archive audit at fork commit `e35c37500f49ac912b91fdf1c218f528bee21150`, blob `0b2e5e099aca10ab21037f1cb48aa8478fa3a073`. The separate standalone file has a computed hash below, not a separately recorded original checksum.
- [Circle escape replay](mathlib-lonely-circle/README.md). Original note records four named axiom audits, including two period-one specializations. The audited patched Mathlib module blob `a057cfdaf42d4bffc3424036a453ee096157dfd9` was matched in the pinned fork checkout `3eae74e6a928c86b0ca67833afb8512439025c4e`. The companion audit imports that patched module, not an arbitrary Mathlib version. Its own SHA-256 below was computed now rather than recorded in the earlier note.

The cited historic checks report only `propext`, `Classical.choice`, and `Quot.sound` for the named declarations. Exact source archive does not constitute a new Lean run, current official LeftToSolve verdict, or unconditional solution of Collatz or Lonely Runner. The last two standalone audit files have source-linked historical notes rather than an independently recorded exact file checksum; the matching patched module revision is documented separately.

## Exact source identifiers

```text
CollatzBoundedDescentAudit.lean
  blob ddcb3ee25b9ecc5d423662dc5184ab53907f4a15
  sha256 c27ca9e1d36146191538858c39a79639a4d7832a4d3312d3049b76804cff0ec9
HilbertMidpointPropagationAudit.lean
  blob 351ccb672dada5a425b4043aedcb71599cef656d
  sha256 16fb4d674db52264f3612630bdab0d2dd2419d8777790810b5104b066d850e18
ErdosIndependentSetAudit.lean
  blob b30f61603c975478b7a2453489dd526385eb9d9e
  sha256 5924ed13b38963801579a74f8f823b6e45aedde367faef12f87a3099b0f60d90
mathlib-lonely-circle/LonelyCircleOrbitAudit.lean
  blob 4281466c2c2ff61859756a4ff554820a54ef28f3
  sha256 7d7d65f5ad5941ac5f930ee74cf0d6dcd05146fdecf4fe4904c0e81c78a78edb
```

## Four remaining PR #33 Lean files already public (identical blob)

- [CollatzResiduePlateaus.lean](https://github.com/ilakkmanoharan/lemmalib/blob/763ab396537737a1a0d351e1e68b3c3bf44901cc/mathlib/47399/contributions/Archive/Collatz/ResiduePlateaus.lean), blob `f07fa78631c2226948c087a199af06e0265ec47a`.
- [HilbertOctantBasin.lean](https://github.com/ilakkmanoharan/lemmalib/blob/763ab396537737a1a0d351e1e68b3c3bf44901cc/left-to-solve/sources/fork/13/research/hilbert-octant-strict-basin/HilbertOctantBasin.lean), blob `cb35b1e3f96a888379117d99c5d45d9f58433c62`.
- [HilbertOctantCatalogueAudit.lean](https://github.com/ilakkmanoharan/lemmalib/blob/763ab396537737a1a0d351e1e68b3c3bf44901cc/left-to-solve/sources/fork/13/research/hilbert-octant-strict-basin/HilbertOctantCatalogueAudit.lean), blob `4c96ba35a834ccc1669d531ed8ebbd9423653b78`.
- [HilbertWeightedRecurrenceAudit.lean](https://github.com/ilakkmanoharan/lemmalib/blob/763ab396537737a1a0d351e1e68b3c3bf44901cc/left-to-solve/sources/fork/10/research/hilbert-weighted-affine-recurrence/HilbertWeightedRecurrenceAudit.lean), blob `cfc337959cc5e30ba1b4abb37715d070e5288ce3`.

Mathlib PRs [#47394](https://github.com/leanprover-community/mathlib4/pull/47394), [#47395](https://github.com/leanprover-community/mathlib4/pull/47395), [#47396](https://github.com/leanprover-community/mathlib4/pull/47396), [#47397](https://github.com/leanprover-community/mathlib4/pull/47397), [#47398](https://github.com/leanprover-community/mathlib4/pull/47398), [#47399](https://github.com/leanprover-community/mathlib4/pull/47399), and [#47400](https://github.com/leanprover-community/mathlib4/pull/47400) were all closed unmerged as of the archive audit. Historical notes may reflect their earlier open state. No duplicate upstream submission or claim of current acceptance. Existing original PR/reproduction links provide the prior public venue evidence, distinct from this archive.
