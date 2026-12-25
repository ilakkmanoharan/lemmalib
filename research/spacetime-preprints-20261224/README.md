# SpacetimeGeometryLab research preprint series — version 1

Author: Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416).
Date: 2026-12-24. License: CC BY 4.0 for manuscript text. Resource type: preprint. AI-assisted, non-peer-reviewed; independent expert review pending. No claim that continuous physical theories are Lean-verified.

## Manuscripts
- [Spatial geometry, causal accessibility, and observational degeneracy](Spacetime_Geometry_Causal_Connectivity.md): Spacetime_Geometry_Causal_Connectivity.pdf
- [Recursive metric limits, curvature blow-up and dimension stability](Recursive_Metric_Limits_Curvature_Dimension.md): Recursive_Metric_Limits_Curvature_Dimension.pdf
- [Finite-scale spectral dimension in compactified lattices and recursive gasket graphs](Fractal_Diffusion_Spectral_Dimension.md): Fractal_Diffusion_Spectral_Dimension.pdf

## Source and task provenance

Pinned public archive commit: e4633c97fc4b21fa8dbced360d0abc274022254c.

- Phase I PRs: SG-01=#7, SG-02=#3, SG-03=#2, SG-04=#4, SG-05=#1, SG-06=#6, SG-07=#5, SG-08=#10, SG-09=#9, SG-10=#8, SG-11=#12, SG-12=#11, SG-13=#13, SG-14=#15, SG-15=#14.
- Phase II PRs: RS-01=#20, RS-02=#19, RS-03=#25, RS-04=#22, RS-05=#24, RS-06=#17, RS-07=#18, RS-08=#26, RS-09=#21, RS-10=#16, RS-11=#23 (drafts).
- Original PRs: https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pulls (private; public readers should use the archives in lemmalib).
- From either archived source directory, run `python -m unittest discover -s experiments -v`. Use the pinned Lean toolchain and the archived `scripts/check-lean.sh` for the restricted certificates. 40 tests rerun successfully; 58 source blobs verified against the public archive manifest. The earlier CI audit reported 26 declarations without sorryAx or custom axioms. Lean was not rerun locally during manuscript preparation.

## Submission scope

Submit manuscripts individually as preprints, not as formally verified continuous-spacetime results. Zenodo is a repository for citable deposits, not peer review. SciLayer and alphaXiv require account access and their current submission workflow. CCChallenge is Collatz-specific; the spacetime manuscripts are not appropriate for that venue. Google DeepMind Formal Conjectures requires suitable genuinely open formal conjectures; Formal Papers requires actual formalization. The present papers do not satisfy these criteria. Do not represent the archive as an accepted external submission.

## SciLayer submission receipts

All three upload forms displayed successful upload and reviewer access. The submission listing still displayed no submissions, so the final indexing/review state has not been independently confirmed.

- [Spatial geometry](https://sci-layer.vercel.app/submissions?submitted=spatial-geometry-causal-accessibility-and-observational-degeneracy-my2e8p0y)
- [Recursive metrics](https://sci-layer.vercel.app/submissions?submitted=recursive-metric-limits-curvature-blow-up-and-dimension-stability-my2e9fhf)
- [Spectral dimension](https://sci-layer.vercel.app/submissions?submitted=finite-scale-spectral-dimension-in-compactified-lattices-and-recursive-gasket-graphs-my2ea099)

## Zenodo publication records (24 December 2026)

All three manuscripts are publicly deposited as version 1 preprints, with CC BY 4.0 licensing under Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416).

- Spatial geometry, causal accessibility, and observational degeneracy: https://doi.org/10.5281/zenodo.25619443
- Recursive metric limits, curvature blow-up and dimension stability: https://doi.org/10.5281/zenodo.25619461
- Finite-scale spectral dimension in compactified lattices and recursive gasket graphs: https://doi.org/10.5281/zenodo.25619486

These deposits are not peer-review acceptance or verification of the continuous physical claims.

## Formalization follow-up

- [RS-02 real metric-limit stability draft](https://github.com/ilakkmanoharan/mathlib4/pull/11): five Lean theorems: pointwise limit, two-sided distance bounds, separation, existence under a vanishing relative tail estimate, and ratio-to-tail comparison. Lean 4.37.0-rc2 compiled all five declarations in [successful CI run 51718520291](https://github.com/ilakkmanoharan/mathlib4/actions/runs/51718520291), job 159879287698. Each theorem reported exactly `propext`, `Classical.choice`, and `Quot.sound` (no `sorryAx` or custom axioms). Verified source blob `12e09c8553028b615e681fe02306f19f26c16acd`; verified head `b4a07dedc76aebf1cc7a666d0bfa8b9098a4a79f`. This is a conditional real metric-kernel result, not a complete formalization of the continuum or physical model. Independent mathematical review remains open. No upstream Mathlib PR. [Google DeepMind Formal Conjectures issue #11818](https://github.com/google-deepmind/formal-conjectures/issues/11818) was submitted and verified open under @ilakkmanoharan. It requests inclusion of the existing MathOverflow 313888 nonnegative-Ricci embedding conjecture (original author Vladimir Zolotov; existing LeftToSolve statement credited to @OrcaWhisper), not a solution claim. Formal Papers submission remains pending scope and faithful full formalization.


AlphaXiv Google sign-in is now successful. The AI Track MCP publishing integration is unavailable here and the account has an existing Collatz draft; no new publication was submitted. SciLayer still displays a successful upload receipt and an empty submissions list. No duplicate uploads were attempted.
