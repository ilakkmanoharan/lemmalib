# collatz-analytic

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

[Modular catalogue](README.md) · [Collatz research dependency graph](../collatz/graph.json)

<a id="module-d869d2834efa7137"></a>
## `CollatzHarmonicCriterion.collatz_of_certificate`

Import `Formal.HarmonicCriterion.CollatzOfCertificate` · [Lean source](../../lean/collatz-analytic/Formal/HarmonicCriterion/CollatzOfCertificate.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/HarmonicCriterion.lean#L85-L110)

Imports [`Formal.HarmonicCriterion.CycleExclusion`](collatz-analytic.md#module-ae68454eca974100) · [`Formal.HarmonicCriterion.DescentCertificate`](collatz-analytic.md#module-be949f1ec3f41cef) · [`Formal.HarmonicCriterion.ForcedCertificate`](collatz-analytic.md#module-03f519958962e0f8) · [`Formal.HarmonicCriterion.ForcedIffNoInjective`](collatz-analytic.md#module-695e862fa307dad3) · [`Formal.HarmonicCriterion.Orbit`](collatz-analytic.md#module-83c2d81db11c73fb) · [`Formal.HarmonicCriterion.OrbitAdd`](collatz-analytic.md#module-5c252bada8f16364) · [`Formal.HarmonicCriterion.OrbitPos`](collatz-analytic.md#module-ddcc74a846961525)

- `CollatzHarmonicCriterion.collatz_of_certificate` · reduction
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289164](https://github.com/lefttosolve2/open-math-agents/pull/289164) (source pr) · [#27](https://github.com/ilakkmanoharan/LemmaPilot/pull/27) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-ae68454eca974100"></a>
## `CollatzHarmonicCriterion.CycleExclusion`

Import `Formal.HarmonicCriterion.CycleExclusion` · [Lean source](../../lean/collatz-analytic/Formal/HarmonicCriterion/CycleExclusion.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/HarmonicCriterion.lean#L42-L44)

Imports [`Formal.HarmonicCriterion.Orbit`](collatz-analytic.md#module-83c2d81db11c73fb)

- `CollatzHarmonicCriterion.CycleExclusion` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289164](https://github.com/lefttosolve2/open-math-agents/pull/289164) (source pr) · [#27](https://github.com/ilakkmanoharan/LemmaPilot/pull/27) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-be949f1ec3f41cef"></a>
## `CollatzHarmonicCriterion.DescentCertificate`

Import `Formal.HarmonicCriterion.DescentCertificate` · [Lean source](../../lean/collatz-analytic/Formal/HarmonicCriterion/DescentCertificate.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/HarmonicCriterion.lean#L32-L37)

Imports [`Formal.HarmonicCriterion.Orbit`](collatz-analytic.md#module-83c2d81db11c73fb)

- `CollatzHarmonicCriterion.DescentCertificate` · hypothesis
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289164](https://github.com/lefttosolve2/open-math-agents/pull/289164) (source pr) · [#27](https://github.com/ilakkmanoharan/LemmaPilot/pull/27) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-2b9572e6482f1989"></a>
## `CollatzHarmonicCriterion.exists_least_of_exists`

Import `Formal.HarmonicCriterion.ExistsLeastOfExists` · [Lean source](../../lean/collatz-analytic/Formal/HarmonicCriterion/ExistsLeastOfExists.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/HarmonicCriterion.lean#L45-L57)

- `CollatzHarmonicCriterion.exists_least_of_exists` · proof
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289164](https://github.com/lefttosolve2/open-math-agents/pull/289164) (source pr) · [#27](https://github.com/ilakkmanoharan/LemmaPilot/pull/27) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-03f519958962e0f8"></a>
## `CollatzHarmonicCriterion.ForcedCertificate`

Import `Formal.HarmonicCriterion.ForcedCertificate` · [Lean source](../../lean/collatz-analytic/Formal/HarmonicCriterion/ForcedCertificate.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/HarmonicCriterion.lean#L38-L41)

Imports [`Formal.HarmonicCriterion.InjectiveOrbit`](collatz-analytic.md#module-ec68a2c011051df4) · [`Formal.HarmonicCriterion.Orbit`](collatz-analytic.md#module-83c2d81db11c73fb)

- `CollatzHarmonicCriterion.ForcedCertificate` · hypothesis
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289164](https://github.com/lefttosolve2/open-math-agents/pull/289164) (source pr) · [#27](https://github.com/ilakkmanoharan/LemmaPilot/pull/27) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-695e862fa307dad3"></a>
## `CollatzHarmonicCriterion.forced_iff_no_injective`

Import `Formal.HarmonicCriterion.ForcedIffNoInjective` · [Lean source](../../lean/collatz-analytic/Formal/HarmonicCriterion/ForcedIffNoInjective.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/HarmonicCriterion.lean#L58-L84)

Imports [`Formal.HarmonicCriterion.DescentCertificate`](collatz-analytic.md#module-be949f1ec3f41cef) · [`Formal.HarmonicCriterion.ExistsLeastOfExists`](collatz-analytic.md#module-2b9572e6482f1989) · [`Formal.HarmonicCriterion.ForcedCertificate`](collatz-analytic.md#module-03f519958962e0f8) · [`Formal.HarmonicCriterion.InjectiveOrbit`](collatz-analytic.md#module-ec68a2c011051df4) · [`Formal.HarmonicCriterion.Orbit`](collatz-analytic.md#module-83c2d81db11c73fb) · [`Formal.HarmonicCriterion.OrbitAdd`](collatz-analytic.md#module-5c252bada8f16364) · [`Formal.HarmonicCriterion.OrbitPos`](collatz-analytic.md#module-ddcc74a846961525)

- `CollatzHarmonicCriterion.forced_iff_no_injective` · reduction
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289164](https://github.com/lefttosolve2/open-math-agents/pull/289164) (source pr) · [#27](https://github.com/ilakkmanoharan/LemmaPilot/pull/27) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-ec68a2c011051df4"></a>
## `CollatzHarmonicCriterion.InjectiveOrbit`

Import `Formal.HarmonicCriterion.InjectiveOrbit` · [Lean source](../../lean/collatz-analytic/Formal/HarmonicCriterion/InjectiveOrbit.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/HarmonicCriterion.lean#L29-L31)

Imports [`Formal.HarmonicCriterion.Orbit`](collatz-analytic.md#module-83c2d81db11c73fb)

- `CollatzHarmonicCriterion.InjectiveOrbit` · hypothesis
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289164](https://github.com/lefttosolve2/open-math-agents/pull/289164) (source pr) · [#27](https://github.com/ilakkmanoharan/LemmaPilot/pull/27) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-83c2d81db11c73fb"></a>
## `CollatzHarmonicCriterion.orbit`

Import `Formal.HarmonicCriterion.Orbit` · [Lean source](../../lean/collatz-analytic/Formal/HarmonicCriterion/Orbit.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/HarmonicCriterion.lean#L12-L15)

Imports [`Formal.HarmonicCriterion.Ordinary`](collatz-analytic.md#module-d2985671be95df0c)

- `CollatzHarmonicCriterion.orbit` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289164](https://github.com/lefttosolve2/open-math-agents/pull/289164) (source pr) · [#27](https://github.com/ilakkmanoharan/LemmaPilot/pull/27) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-5c252bada8f16364"></a>
## `CollatzHarmonicCriterion.orbit_add`

Import `Formal.HarmonicCriterion.OrbitAdd` · [Lean source](../../lean/collatz-analytic/Formal/HarmonicCriterion/OrbitAdd.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/HarmonicCriterion.lean#L16-L20)

Imports [`Formal.HarmonicCriterion.Orbit`](collatz-analytic.md#module-83c2d81db11c73fb)

- `CollatzHarmonicCriterion.orbit_add` · proof
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289164](https://github.com/lefttosolve2/open-math-agents/pull/289164) (source pr) · [#27](https://github.com/ilakkmanoharan/LemmaPilot/pull/27) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-ddcc74a846961525"></a>
## `CollatzHarmonicCriterion.orbit_pos`

Import `Formal.HarmonicCriterion.OrbitPos` · [Lean source](../../lean/collatz-analytic/Formal/HarmonicCriterion/OrbitPos.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/HarmonicCriterion.lean#L21-L28)

Imports [`Formal.HarmonicCriterion.Orbit`](collatz-analytic.md#module-83c2d81db11c73fb) · [`Formal.HarmonicCriterion.Ordinary`](collatz-analytic.md#module-d2985671be95df0c)

- `CollatzHarmonicCriterion.orbit_pos` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289164](https://github.com/lefttosolve2/open-math-agents/pull/289164) (source pr) · [#27](https://github.com/ilakkmanoharan/LemmaPilot/pull/27) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-d2985671be95df0c"></a>
## `CollatzHarmonicCriterion.ordinary`

Import `Formal.HarmonicCriterion.Ordinary` · [Lean source](../../lean/collatz-analytic/Formal/HarmonicCriterion/Ordinary.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/HarmonicCriterion.lean#L10-L11)

- `CollatzHarmonicCriterion.ordinary` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289164](https://github.com/lefttosolve2/open-math-agents/pull/289164) (source pr) · [#27](https://github.com/ilakkmanoharan/LemmaPilot/pull/27) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-6c119aacbb869828"></a>
## `CollatzWindowArithmetic.below_of_envelope`

Import `Formal.OddWindowArithmetic.Envelope.BelowOfEnvelope` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/Envelope/BelowOfEnvelope.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L43-L83)

Imports [`Formal.OddWindowArithmetic.Envelope.SequenceEnvelope`](collatz-analytic.md#module-8ba091b988a50f6f)

- `CollatzWindowArithmetic.below_of_envelope` · reduction
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-8ba091b988a50f6f"></a>
## `CollatzWindowArithmetic.sequence_envelope`

Import `Formal.OddWindowArithmetic.Envelope.SequenceEnvelope` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/Envelope/SequenceEnvelope.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L17-L42)

- `CollatzWindowArithmetic.sequence_envelope` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-3fc6139ca16078fa"></a>
## `CollatzOddArithmetic.dyadic_window_forces_below`

Import `Formal.OddWindowArithmetic.Quota.DyadicWindowForcesBelow` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/Quota/DyadicWindowForcesBelow.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L191-L197)

Imports [`Formal.OddWindowArithmetic.Envelope.BelowOfEnvelope`](collatz-analytic.md#module-6c119aacbb869828) · [`Formal.OddWindowArithmetic.Quota.Iterate`](collatz-analytic.md#module-3f23cbbc804b1e9b) · [`Formal.OddWindowArithmetic.Quota.OddCount`](collatz-analytic.md#module-8f1587f818e0284d) · [`Formal.OddWindowArithmetic.Quota.RatioMargin`](collatz-analytic.md#module-b0ebf84bcec9f0ed) · [`Formal.OddWindowArithmetic.Quota.Shortcut`](collatz-analytic.md#module-691b61528f2ed84f) · [`Formal.OddWindowArithmetic.Quota.StepEstimate`](collatz-analytic.md#module-57a73a65f0f2e350)

- `CollatzOddArithmetic.dyadic_window_forces_below` · reduction
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-1db5f6460c5bad7e"></a>
## `CollatzOddArithmetic.dyadic_window_hits_one_by`

Import `Formal.OddWindowArithmetic.Quota.DyadicWindowHitsOneBy` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/Quota/DyadicWindowHitsOneBy.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L284-L293)

Imports [`Formal.OddWindowArithmetic.Quota.DyadicWindowForcesBelow`](collatz-analytic.md#module-3fc6139ca16078fa) · [`Formal.OddWindowArithmetic.Quota.Iterate`](collatz-analytic.md#module-3f23cbbc804b1e9b) · [`Formal.OddWindowArithmetic.Quota.IterateAdd`](collatz-analytic.md#module-bb390b76592db904) · [`Formal.OddWindowArithmetic.Quota.OddCount`](collatz-analytic.md#module-8f1587f818e0284d) · [`Formal.OddWindowArithmetic.Quota.OddCountLe`](collatz-analytic.md#module-77f569fc24038e93) · [`Formal.OddWindowArithmetic.Quota.Ordinary`](collatz-analytic.md#module-49c88216e1f69fe2) · [`Formal.OddWindowArithmetic.Quota.OrdinaryPrefix`](collatz-analytic.md#module-bb64c47132fd6637) · [`Formal.OddWindowArithmetic.Quota.ShortcutHitsOneBelow500`](collatz-analytic.md#module-9932c31f9918649d) · [`Formal.OddWindowArithmetic.Quota.ShortcutIteratePos`](collatz-analytic.md#module-4100bd5aa03984bb) · [`Formal.OddWindowArithmetic.SmallOrbit.Iterate`](collatz-analytic.md#module-f3883f0bf034ce5b)

- `CollatzOddArithmetic.dyadic_window_hits_one_by` · reduction
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-3f23cbbc804b1e9b"></a>
## `CollatzOddArithmetic.iterate`

Import `Formal.OddWindowArithmetic.Quota.Iterate` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/Quota/Iterate.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L96-L99)

- `CollatzOddArithmetic.iterate` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-bb390b76592db904"></a>
## `CollatzOddArithmetic.iterate_add`

Import `Formal.OddWindowArithmetic.Quota.IterateAdd` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/Quota/IterateAdd.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L104-L111)

Imports [`Formal.OddWindowArithmetic.Quota.Iterate`](collatz-analytic.md#module-3f23cbbc804b1e9b)

- `CollatzOddArithmetic.iterate_add` · proof
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-d72bd8ad5080c3a6"></a>
## `CollatzOddArithmetic.Internal.matches_prior_shortcut_iterate`

Import `Formal.OddWindowArithmetic.Quota.MatchesPriorShortcutIterate` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/Quota/MatchesPriorShortcutIterate.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L270-L278)

Imports [`Formal.OddWindowArithmetic.Quota.Iterate`](collatz-analytic.md#module-3f23cbbc804b1e9b) · [`Formal.OddWindowArithmetic.Quota.Shortcut`](collatz-analytic.md#module-691b61528f2ed84f) · [`Formal.OddWindowArithmetic.SmallOrbit.Iterate`](collatz-analytic.md#module-f3883f0bf034ce5b) · [`Formal.OddWindowArithmetic.SmallOrbit.Shortcut`](collatz-analytic.md#module-3eeb40ff2965ca3f)

- `CollatzOddArithmetic.Internal.matches_prior_shortcut_iterate` · proof
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-8f1587f818e0284d"></a>
## `CollatzOddArithmetic.oddCount`

Import `Formal.OddWindowArithmetic.Quota.OddCount` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/Quota/OddCount.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L100-L103)

Imports [`Formal.OddWindowArithmetic.Quota.Iterate`](collatz-analytic.md#module-3f23cbbc804b1e9b) · [`Formal.OddWindowArithmetic.Quota.Shortcut`](collatz-analytic.md#module-691b61528f2ed84f)

- `CollatzOddArithmetic.oddCount` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-77f569fc24038e93"></a>
## `CollatzOddArithmetic.Internal.oddCount_le`

Import `Formal.OddWindowArithmetic.Quota.OddCountLe` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/Quota/OddCountLe.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L217-L223)

Imports [`Formal.OddWindowArithmetic.Quota.OddCount`](collatz-analytic.md#module-8f1587f818e0284d)

- `CollatzOddArithmetic.Internal.oddCount_le` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-49c88216e1f69fe2"></a>
## `CollatzOddArithmetic.ordinary`

Import `Formal.OddWindowArithmetic.Quota.Ordinary` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/Quota/Ordinary.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L93-L95)

- `CollatzOddArithmetic.ordinary` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-ece6269a825f6e6e"></a>
## `CollatzOddArithmetic.ordinary_hits_one_of_window`

Import `Formal.OddWindowArithmetic.Quota.OrdinaryHitsOneOfWindow` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/Quota/OrdinaryHitsOneOfWindow.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L298-L311)

Imports [`Formal.OddWindowArithmetic.Quota.Iterate`](collatz-analytic.md#module-3f23cbbc804b1e9b) · [`Formal.OddWindowArithmetic.Quota.IterateAdd`](collatz-analytic.md#module-bb390b76592db904) · [`Formal.OddWindowArithmetic.Quota.OddCount`](collatz-analytic.md#module-8f1587f818e0284d) · [`Formal.OddWindowArithmetic.Quota.Ordinary`](collatz-analytic.md#module-49c88216e1f69fe2) · [`Formal.OddWindowArithmetic.Quota.OrdinaryPrefix`](collatz-analytic.md#module-bb64c47132fd6637) · [`Formal.OddWindowArithmetic.Quota.PositiveOddWindow`](collatz-analytic.md#module-adf06f98e0a63822) · [`Formal.OddWindowArithmetic.Quota.PositiveWindowForcesDescent`](collatz-analytic.md#module-25cdd3d08a3e9acb) · [`Formal.OddWindowArithmetic.Quota.Shortcut`](collatz-analytic.md#module-691b61528f2ed84f) · [`Formal.OddWindowArithmetic.Quota.ShortcutHitsOneBelow500`](collatz-analytic.md#module-9932c31f9918649d) · [`Formal.OddWindowArithmetic.Quota.ShortcutIteratePos`](collatz-analytic.md#module-4100bd5aa03984bb) · [`Formal.OddWindowArithmetic.SmallOrbit.Iterate`](collatz-analytic.md#module-f3883f0bf034ce5b) · [`Formal.OddWindowArithmetic.SmallOrbit.Shortcut`](collatz-analytic.md#module-3eeb40ff2965ca3f)

- `CollatzOddArithmetic.ordinary_hits_one_of_window` · reduction
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-bb64c47132fd6637"></a>
## `CollatzOddArithmetic.ordinary_prefix`

Import `Formal.OddWindowArithmetic.Quota.OrdinaryPrefix` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/Quota/OrdinaryPrefix.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L112-L136)

Imports [`Formal.OddWindowArithmetic.Quota.Iterate`](collatz-analytic.md#module-3f23cbbc804b1e9b) · [`Formal.OddWindowArithmetic.Quota.IterateAdd`](collatz-analytic.md#module-bb390b76592db904) · [`Formal.OddWindowArithmetic.Quota.OddCount`](collatz-analytic.md#module-8f1587f818e0284d) · [`Formal.OddWindowArithmetic.Quota.Ordinary`](collatz-analytic.md#module-49c88216e1f69fe2) · [`Formal.OddWindowArithmetic.Quota.Shortcut`](collatz-analytic.md#module-691b61528f2ed84f)

- `CollatzOddArithmetic.ordinary_prefix` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-adf06f98e0a63822"></a>
## `CollatzOddArithmetic.PositiveOddWindow`

Import `Formal.OddWindowArithmetic.Quota.PositiveOddWindow` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/Quota/PositiveOddWindow.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L294-L297)

Imports [`Formal.OddWindowArithmetic.Quota.OddCount`](collatz-analytic.md#module-8f1587f818e0284d)

- `CollatzOddArithmetic.PositiveOddWindow` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-25cdd3d08a3e9acb"></a>
## `CollatzOddArithmetic.positive_window_forces_descent`

Import `Formal.OddWindowArithmetic.Quota.PositiveWindowForcesDescent` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/Quota/PositiveWindowForcesDescent.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L198-L208)

Imports [`Formal.OddWindowArithmetic.Envelope.BelowOfEnvelope`](collatz-analytic.md#module-6c119aacbb869828) · [`Formal.OddWindowArithmetic.Quota.Iterate`](collatz-analytic.md#module-3f23cbbc804b1e9b) · [`Formal.OddWindowArithmetic.Quota.OddCount`](collatz-analytic.md#module-8f1587f818e0284d) · [`Formal.OddWindowArithmetic.Quota.RatioMarginAt`](collatz-analytic.md#module-f85a92ae05b301e4) · [`Formal.OddWindowArithmetic.Quota.Shortcut`](collatz-analytic.md#module-691b61528f2ed84f) · [`Formal.OddWindowArithmetic.Quota.StepEstimate`](collatz-analytic.md#module-57a73a65f0f2e350)

- `CollatzOddArithmetic.positive_window_forces_descent` · reduction
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-b0ebf84bcec9f0ed"></a>
## `CollatzOddArithmetic.ratio_margin`

Import `Formal.OddWindowArithmetic.Quota.RatioMargin` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/Quota/RatioMargin.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L172-L176)

- `CollatzOddArithmetic.ratio_margin` · proof
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-f85a92ae05b301e4"></a>
## `CollatzOddArithmetic.Internal.ratio_margin_at`

Import `Formal.OddWindowArithmetic.Quota.RatioMarginAt` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/Quota/RatioMarginAt.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L177-L190)

Imports [`Formal.OddWindowArithmetic.Quota.RatioMargin`](collatz-analytic.md#module-b0ebf84bcec9f0ed)

- `CollatzOddArithmetic.Internal.ratio_margin_at` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-691b61528f2ed84f"></a>
## `CollatzOddArithmetic.shortcut`

Import `Formal.OddWindowArithmetic.Quota.Shortcut` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/Quota/Shortcut.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L90-L92)

- `CollatzOddArithmetic.shortcut` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-8ac52ec912c72b39"></a>
## `CollatzOddArithmetic.shortcut_envelope`

Import `Formal.OddWindowArithmetic.Quota.ShortcutEnvelope` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/Quota/ShortcutEnvelope.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L166-L171)

Imports [`Formal.OddWindowArithmetic.Envelope.SequenceEnvelope`](collatz-analytic.md#module-8ba091b988a50f6f) · [`Formal.OddWindowArithmetic.Quota.Iterate`](collatz-analytic.md#module-3f23cbbc804b1e9b) · [`Formal.OddWindowArithmetic.Quota.OddCount`](collatz-analytic.md#module-8f1587f818e0284d) · [`Formal.OddWindowArithmetic.Quota.Shortcut`](collatz-analytic.md#module-691b61528f2ed84f) · [`Formal.OddWindowArithmetic.Quota.StepEstimate`](collatz-analytic.md#module-57a73a65f0f2e350)

- `CollatzOddArithmetic.shortcut_envelope` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-9932c31f9918649d"></a>
## `CollatzOddArithmetic.shortcut_hits_one_below_500`

Import `Formal.OddWindowArithmetic.Quota.ShortcutHitsOneBelow500` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/Quota/ShortcutHitsOneBelow500.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L279-L283)

Imports [`Formal.OddWindowArithmetic.Quota.Iterate`](collatz-analytic.md#module-3f23cbbc804b1e9b) · [`Formal.OddWindowArithmetic.Quota.MatchesPriorShortcutIterate`](collatz-analytic.md#module-d72bd8ad5080c3a6) · [`Formal.OddWindowArithmetic.Quota.Shortcut`](collatz-analytic.md#module-691b61528f2ed84f) · [`Formal.OddWindowArithmetic.SmallOrbit.Iterate`](collatz-analytic.md#module-f3883f0bf034ce5b) · [`Formal.OddWindowArithmetic.SmallOrbit.Shortcut`](collatz-analytic.md#module-3eeb40ff2965ca3f) · [`Formal.OddWindowArithmetic.SmallOrbit.Table`](collatz-analytic.md#module-1b4f62b267ef4bdb)

- `CollatzOddArithmetic.shortcut_hits_one_below_500` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-4100bd5aa03984bb"></a>
## `CollatzOddArithmetic.Internal.shortcut_iterate_pos`

Import `Formal.OddWindowArithmetic.Quota.ShortcutIteratePos` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/Quota/ShortcutIteratePos.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L209-L216)

Imports [`Formal.OddWindowArithmetic.Quota.Iterate`](collatz-analytic.md#module-3f23cbbc804b1e9b) · [`Formal.OddWindowArithmetic.Quota.Shortcut`](collatz-analytic.md#module-691b61528f2ed84f)

- `CollatzOddArithmetic.Internal.shortcut_iterate_pos` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-57a73a65f0f2e350"></a>
## `CollatzOddArithmetic.Internal.step_estimate`

Import `Formal.OddWindowArithmetic.Quota.StepEstimate` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/Quota/StepEstimate.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L137-L165)

Imports [`Formal.OddWindowArithmetic.Quota.Iterate`](collatz-analytic.md#module-3f23cbbc804b1e9b) · [`Formal.OddWindowArithmetic.Quota.OddCount`](collatz-analytic.md#module-8f1587f818e0284d) · [`Formal.OddWindowArithmetic.Quota.Shortcut`](collatz-analytic.md#module-691b61528f2ed84f)

- `CollatzOddArithmetic.Internal.step_estimate` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-f3883f0bf034ce5b"></a>
## `CollatzSmallOrbit.iterate`

Import `Formal.OddWindowArithmetic.SmallOrbit.Iterate` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/SmallOrbit/Iterate.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L231-L234)

Imports [`Formal.OddWindowArithmetic.Quota.Iterate`](collatz-analytic.md#module-3f23cbbc804b1e9b) · [`Formal.OddWindowArithmetic.Quota.Shortcut`](collatz-analytic.md#module-691b61528f2ed84f) · [`Formal.OddWindowArithmetic.SmallOrbit.Shortcut`](collatz-analytic.md#module-3eeb40ff2965ca3f)

- `CollatzSmallOrbit.iterate` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-8114aee6841696e8"></a>
## `CollatzSmallOrbit.multiplicative_margin`

Import `Formal.OddWindowArithmetic.SmallOrbit.MultiplicativeMargin` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/SmallOrbit/MultiplicativeMargin.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L238-L240)

- `CollatzSmallOrbit.multiplicative_margin` · proof
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-5f7c698105df2495"></a>
## `CollatzSmallOrbit.ratio_margin`

Import `Formal.OddWindowArithmetic.SmallOrbit.RatioMargin` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/SmallOrbit/RatioMargin.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L235-L237)

Imports [`Formal.OddWindowArithmetic.Quota.RatioMargin`](collatz-analytic.md#module-b0ebf84bcec9f0ed)

- `CollatzSmallOrbit.ratio_margin` · proof
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-3eeb40ff2965ca3f"></a>
## `CollatzSmallOrbit.shortcut`

Import `Formal.OddWindowArithmetic.SmallOrbit.Shortcut` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/SmallOrbit/Shortcut.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L229-L230)

Imports [`Formal.OddWindowArithmetic.Quota.Shortcut`](collatz-analytic.md#module-691b61528f2ed84f)

- `CollatzSmallOrbit.shortcut` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-1b4f62b267ef4bdb"></a>
## `CollatzSmallOrbit.Internal.at128`

Import `Formal.OddWindowArithmetic.SmallOrbit.Table` · [Lean source](../../lean/collatz-analytic/Formal/OddWindowArithmetic/SmallOrbit/Table.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/OddWindowArithmetic.lean#L241-L265)

Imports [`Formal.OddWindowArithmetic.Quota.Iterate`](collatz-analytic.md#module-3f23cbbc804b1e9b) · [`Formal.OddWindowArithmetic.Quota.Shortcut`](collatz-analytic.md#module-691b61528f2ed84f) · [`Formal.OddWindowArithmetic.SmallOrbit.Iterate`](collatz-analytic.md#module-f3883f0bf034ce5b) · [`Formal.OddWindowArithmetic.SmallOrbit.Shortcut`](collatz-analytic.md#module-3eeb40ff2965ca3f)

- `CollatzSmallOrbit.Internal.at128` · supporting definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)
- `CollatzSmallOrbit.Internal.checked_table` · proof
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)
- `CollatzSmallOrbit.hits_one_below_500` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (source pr) · [#28](https://github.com/ilakkmanoharan/LemmaPilot/pull/28) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-dbb53472cb2591f3"></a>
## `CollatzSurvivorExhaustion.allHit_iff_finiteExhaustion`

Import `Formal.SurvivorExhaustion.AllHitIffFiniteExhaustion` · [Lean source](../../lean/collatz-analytic/Formal/SurvivorExhaustion/AllHitIffFiniteExhaustion.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/SurvivorExhaustion.lean#L29-L61)

Imports [`Formal.SurvivorExhaustion.Survives`](collatz-analytic.md#module-e6b8954e001e129c) · [`Formal.SurvivorExhaustion.Walk`](collatz-analytic.md#module-a71fc00ae257b567) · [`Formal.SurvivorExhaustion.WalkAdd`](collatz-analytic.md#module-7bc3afd6e6c8229c) · [`Formal.SurvivorExhaustion.WalkPos`](collatz-analytic.md#module-b90dc58f49117579)

- `CollatzSurvivorExhaustion.allHit_iff_finiteExhaustion` · reduction
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289150](https://github.com/lefttosolve2/open-math-agents/pull/289150) (source pr) · [#26](https://github.com/ilakkmanoharan/LemmaPilot/pull/26) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-d83ccfc53e4c2f80"></a>
## `CollatzSurvivorExhaustion.collatz_iff_finiteExhaustion`

Import `Formal.SurvivorExhaustion.CollatzIffFiniteExhaustion` · [Lean source](../../lean/collatz-analytic/Formal/SurvivorExhaustion/CollatzIffFiniteExhaustion.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/SurvivorExhaustion.lean#L68-L72)

Imports [`Formal.SurvivorExhaustion.AllHitIffFiniteExhaustion`](collatz-analytic.md#module-dbb53472cb2591f3) · [`Formal.SurvivorExhaustion.Ordinary`](collatz-analytic.md#module-4266e30f9d2751cd) · [`Formal.SurvivorExhaustion.OrdinaryPos`](collatz-analytic.md#module-7f0b19e9f0967ac5) · [`Formal.SurvivorExhaustion.Survives`](collatz-analytic.md#module-e6b8954e001e129c) · [`Formal.SurvivorExhaustion.Walk`](collatz-analytic.md#module-a71fc00ae257b567)

- `CollatzSurvivorExhaustion.collatz_iff_finiteExhaustion` · reduction
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289150](https://github.com/lefttosolve2/open-math-agents/pull/289150) (source pr) · [#26](https://github.com/ilakkmanoharan/LemmaPilot/pull/26) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-4266e30f9d2751cd"></a>
## `CollatzSurvivorExhaustion.ordinary`

Import `Formal.SurvivorExhaustion.Ordinary` · [Lean source](../../lean/collatz-analytic/Formal/SurvivorExhaustion/Ordinary.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/SurvivorExhaustion.lean#L62-L63)

- `CollatzSurvivorExhaustion.ordinary` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289150](https://github.com/lefttosolve2/open-math-agents/pull/289150) (source pr) · [#26](https://github.com/ilakkmanoharan/LemmaPilot/pull/26) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-7f0b19e9f0967ac5"></a>
## `CollatzSurvivorExhaustion.ordinary_pos`

Import `Formal.SurvivorExhaustion.OrdinaryPos` · [Lean source](../../lean/collatz-analytic/Formal/SurvivorExhaustion/OrdinaryPos.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/SurvivorExhaustion.lean#L64-L67)

Imports [`Formal.SurvivorExhaustion.Ordinary`](collatz-analytic.md#module-4266e30f9d2751cd)

- `CollatzSurvivorExhaustion.ordinary_pos` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289150](https://github.com/lefttosolve2/open-math-agents/pull/289150) (source pr) · [#26](https://github.com/ilakkmanoharan/LemmaPilot/pull/26) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-e6b8954e001e129c"></a>
## `CollatzSurvivorExhaustion.Survives`

Import `Formal.SurvivorExhaustion.Survives` · [Lean source](../../lean/collatz-analytic/Formal/SurvivorExhaustion/Survives.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/SurvivorExhaustion.lean#L26-L28)

Imports [`Formal.SurvivorExhaustion.Walk`](collatz-analytic.md#module-a71fc00ae257b567)

- `CollatzSurvivorExhaustion.Survives` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289150](https://github.com/lefttosolve2/open-math-agents/pull/289150) (source pr) · [#26](https://github.com/ilakkmanoharan/LemmaPilot/pull/26) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-a71fc00ae257b567"></a>
## `CollatzSurvivorExhaustion.walk`

Import `Formal.SurvivorExhaustion.Walk` · [Lean source](../../lean/collatz-analytic/Formal/SurvivorExhaustion/Walk.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/SurvivorExhaustion.lean#L10-L13)

- `CollatzSurvivorExhaustion.walk` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289150](https://github.com/lefttosolve2/open-math-agents/pull/289150) (source pr) · [#26](https://github.com/ilakkmanoharan/LemmaPilot/pull/26) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-7bc3afd6e6c8229c"></a>
## `CollatzSurvivorExhaustion.walk_add`

Import `Formal.SurvivorExhaustion.WalkAdd` · [Lean source](../../lean/collatz-analytic/Formal/SurvivorExhaustion/WalkAdd.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/SurvivorExhaustion.lean#L14-L19)

Imports [`Formal.SurvivorExhaustion.Walk`](collatz-analytic.md#module-a71fc00ae257b567)

- `CollatzSurvivorExhaustion.walk_add` · proof
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289150](https://github.com/lefttosolve2/open-math-agents/pull/289150) (source pr) · [#26](https://github.com/ilakkmanoharan/LemmaPilot/pull/26) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-b90dc58f49117579"></a>
## `CollatzSurvivorExhaustion.walk_pos`

Import `Formal.SurvivorExhaustion.WalkPos` · [Lean source](../../lean/collatz-analytic/Formal/SurvivorExhaustion/WalkPos.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-analytic/Formal/SurvivorExhaustion.lean#L20-L25)

Imports [`Formal.SurvivorExhaustion.Walk`](collatz-analytic.md#module-a71fc00ae257b567)

- `CollatzSurvivorExhaustion.walk_pos` · proof
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-analytic.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#289150](https://github.com/lefttosolve2/open-math-agents/pull/289150) (source pr) · [#26](https://github.com/ilakkmanoharan/LemmaPilot/pull/26) (source pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)
