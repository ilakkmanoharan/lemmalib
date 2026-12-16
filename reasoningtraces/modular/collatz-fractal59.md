# collatz-fractal59

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

[Modular catalogue](README.md) · [Collatz research dependency graph](../collatz/graph.json)

<a id="module-d7a991cb751f56a2"></a>
## `Fractal59.catalogue_containsOne_count`

Import `Formal.Fractal59.Catalogue.ContainsOneCount` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Catalogue/ContainsOneCount.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L553-L555)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.catalogue_containsOne_count` · proof
  - `Fractal59.catalogue_containsOne_count._native.native_decide.ax_1_1`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14:D45](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-9d6de7bf6f176557"></a>
## `Fractal59.catalogue_cycleCertificate`

Import `Formal.Fractal59.Catalogue.CycleCertificate` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Catalogue/CycleCertificate.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L468-L471)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCheck`](collatz-fractal59.md#module-d85938acf21dd7e8) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.catalogue_cycleCertificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14:D37](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-d85938acf21dd7e8"></a>
## `Fractal59.catalogue_cycle_check`

Import `Formal.Fractal59.Catalogue.CycleCheck` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Catalogue/CycleCheck.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L465-L467)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.catalogue_cycle_check` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14:D36](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-7a3ed95a964358a8"></a>
## `Fractal59.catalogue_exact_distinct`

Import `Formal.Fractal59.Catalogue.ExactDistinct` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Catalogue/ExactDistinct.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L559-L561)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.catalogue_exact_distinct` · proof
  - `Fractal59.catalogue_exact_distinct._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14:D47](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-892a888894a4560b"></a>
## `Fractal59.catalogue_leastPeriod`

Import `Formal.Fractal59.Catalogue.LeastPeriod` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Catalogue/LeastPeriod.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L518-L524)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.RuleLeastPeriodOfCertificate`](collatz-fractal59.md#module-2d918a05f89e99b2) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.catalogue_leastPeriod` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14:D42](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-164a80f41741187b"></a>
## `Fractal59.catalogue`

Import `Formal.Fractal59.Catalogue.Models` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Catalogue/Models.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L449-L461)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule01`](collatz-fractal59.md#module-2a21bac308f363c9) · [`Formal.Fractal59.Models.Rule02`](collatz-fractal59.md#module-2d4b1de4d2953cba) · [`Formal.Fractal59.Models.Rule03`](collatz-fractal59.md#module-a8a6cfcbedd1ea48) · [`Formal.Fractal59.Models.Rule04`](collatz-fractal59.md#module-a8fff6a47caeb988) · [`Formal.Fractal59.Models.Rule05`](collatz-fractal59.md#module-f0e660eb03d414df) · [`Formal.Fractal59.Models.Rule06`](collatz-fractal59.md#module-75c06be64eecab6e) · [`Formal.Fractal59.Models.Rule07`](collatz-fractal59.md#module-1ac610cc8dbe803a) · [`Formal.Fractal59.Models.Rule08`](collatz-fractal59.md#module-489c473b2490d918) · [`Formal.Fractal59.Models.Rule09`](collatz-fractal59.md#module-8579a2ec579b556c) · [`Formal.Fractal59.Models.Rule10`](collatz-fractal59.md#module-319ef4502224357b) · [`Formal.Fractal59.Models.Rule11`](collatz-fractal59.md#module-c132da933b0085d6) · [`Formal.Fractal59.Models.Rule12`](collatz-fractal59.md#module-d99ba896b48e17d8) · [`Formal.Fractal59.Models.Rule13`](collatz-fractal59.md#module-267b3619bafc9a31) · [`Formal.Fractal59.Models.Rule14`](collatz-fractal59.md#module-b477b8b8f43721c5) · [`Formal.Fractal59.Models.Rule15`](collatz-fractal59.md#module-1260e357924f739b) · [`Formal.Fractal59.Models.Rule16`](collatz-fractal59.md#module-797a676014cf47f4) · [`Formal.Fractal59.Models.Rule17`](collatz-fractal59.md#module-46fee22b15e51170) · [`Formal.Fractal59.Models.Rule18`](collatz-fractal59.md#module-ded384a7c81a794d) · [`Formal.Fractal59.Models.Rule19`](collatz-fractal59.md#module-d1ce55d40939eaeb) · [`Formal.Fractal59.Models.Rule20`](collatz-fractal59.md#module-4015270c39975fb9) · [`Formal.Fractal59.Models.Rule21`](collatz-fractal59.md#module-ea6bbafee0791385) · [`Formal.Fractal59.Models.Rule22`](collatz-fractal59.md#module-225f41c6b1a8ecaa) · [`Formal.Fractal59.Models.Rule23`](collatz-fractal59.md#module-653cac1134273606) · [`Formal.Fractal59.Models.Rule24`](collatz-fractal59.md#module-9498cf057486dec3) · [`Formal.Fractal59.Models.Rule25`](collatz-fractal59.md#module-3f262c7f352bcbc6) · [`Formal.Fractal59.Models.Rule26`](collatz-fractal59.md#module-141d28640a210bde) · [`Formal.Fractal59.Models.Rule27`](collatz-fractal59.md#module-24a5a7579a201794) · [`Formal.Fractal59.Models.Rule28`](collatz-fractal59.md#module-1ff5c356c0babf91) · [`Formal.Fractal59.Models.Rule29`](collatz-fractal59.md#module-357c844452c16a3b) · [`Formal.Fractal59.Models.Rule30`](collatz-fractal59.md#module-e3110ddeef4c66d2) · [`Formal.Fractal59.Models.Rule31`](collatz-fractal59.md#module-5a45ebc63a2ba11d) · [`Formal.Fractal59.Models.Rule32`](collatz-fractal59.md#module-b6e3db9f52229477) · [`Formal.Fractal59.Models.Rule33`](collatz-fractal59.md#module-0c3bc815759dcad3) · [`Formal.Fractal59.Models.Rule34`](collatz-fractal59.md#module-7a506ce99fe9d468) · [`Formal.Fractal59.Models.Rule35`](collatz-fractal59.md#module-876c15586bb956a9) · [`Formal.Fractal59.Models.Rule36`](collatz-fractal59.md#module-ade52e8e9cc62324) · [`Formal.Fractal59.Models.Rule37`](collatz-fractal59.md#module-1bba416bb98fe225) · [`Formal.Fractal59.Models.Rule38`](collatz-fractal59.md#module-c8f1cd6608f327b8) · [`Formal.Fractal59.Models.Rule39`](collatz-fractal59.md#module-0d7a013e8c4cc457) · [`Formal.Fractal59.Models.Rule40`](collatz-fractal59.md#module-5e100f31dd37652e) · [`Formal.Fractal59.Models.Rule41`](collatz-fractal59.md#module-a5f80471a78f08ea) · [`Formal.Fractal59.Models.Rule42`](collatz-fractal59.md#module-e6096db8908b03dd) · [`Formal.Fractal59.Models.Rule43`](collatz-fractal59.md#module-e376b06c616b64ec) · [`Formal.Fractal59.Models.Rule44`](collatz-fractal59.md#module-0451b9aa7f0cab6a) · [`Formal.Fractal59.Models.Rule45`](collatz-fractal59.md#module-d39b349cbef4cb53) · [`Formal.Fractal59.Models.Rule46`](collatz-fractal59.md#module-cef1e16436927143) · [`Formal.Fractal59.Models.Rule47`](collatz-fractal59.md#module-e45c155619e50fb7) · [`Formal.Fractal59.Models.Rule48`](collatz-fractal59.md#module-829809158716aef2) · [`Formal.Fractal59.Models.Rule49`](collatz-fractal59.md#module-ec017542fc90eae1) · [`Formal.Fractal59.Models.Rule50`](collatz-fractal59.md#module-216d366ea0016bb7) · [`Formal.Fractal59.Models.Rule51`](collatz-fractal59.md#module-9b91e4faaa4c1be4) · [`Formal.Fractal59.Models.Rule52`](collatz-fractal59.md#module-6f850642999c6c41) · [`Formal.Fractal59.Models.Rule53`](collatz-fractal59.md#module-33d288925e7b0116) · [`Formal.Fractal59.Models.Rule54`](collatz-fractal59.md#module-e4a660b9f0f5b6dd) · [`Formal.Fractal59.Models.Rule55`](collatz-fractal59.md#module-eaa2fb6f31ec6d6a) · [`Formal.Fractal59.Models.Rule56`](collatz-fractal59.md#module-1f0b79231bf88310) · [`Formal.Fractal59.Models.Rule57`](collatz-fractal59.md#module-75f8670a78a7905a) · [`Formal.Fractal59.Models.Rule58`](collatz-fractal59.md#module-076cb72fc837ae5e) · [`Formal.Fractal59.Models.Rule59`](collatz-fractal59.md#module-d5db4f5df2822b33)

- `Fractal59.catalogue` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)
- `Fractal59.catalogue_size` · proof
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14:D34](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-43406f3da5100cb8"></a>
## `Fractal59.catalogue_omitsOne_count`

Import `Formal.Fractal59.Catalogue.OmitsOneCount` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Catalogue/OmitsOneCount.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L556-L558)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.catalogue_omitsOne_count` · proof
  - `Fractal59.catalogue_omitsOne_count._native.native_decide.ax_1_1`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14:D46](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-ae0d3cdbed7a2a85"></a>
## `Fractal59.catalogue_omitsOne_nonhitter`

Import `Formal.Fractal59.Catalogue.OmitsOneNonhitter` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Catalogue/OmitsOneNonhitter.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L538-L552)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.RuleIterateMemCycle`](collatz-fractal59.md#module-9636bf13653077da) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.catalogue_omitsOne_nonhitter` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14:D44](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-e0bd74a38779a44e"></a>
## `Fractal59.catalogue_positive`

Import `Formal.Fractal59.Catalogue.Positive` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Catalogue/Positive.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L492-L496)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Catalogue.WellFormedCheck`](collatz-fractal59.md#module-11f35f047d24d3c1) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.RuleStepPositive`](collatz-fractal59.md#module-84af4e3c0df67560) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.catalogue_positive` · proof
  - `Fractal59.catalogue_wellFormed_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14:D40](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-11f35f047d24d3c1"></a>
## `Fractal59.catalogue_wellFormed_check`

Import `Formal.Fractal59.Catalogue.WellFormedCheck` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Catalogue/WellFormedCheck.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L462-L464)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.catalogue_wellFormed_check` · proof
  - `Fractal59.catalogue_wellFormed_check._native.native_decide.ax_1_1`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14:D35](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-d808d0c4201bb820"></a>
## `Fractal59.rule30_certificate`

Import `Formal.Fractal59.Certificates.Rule30` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule30.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L597-L599)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule30`](collatz-fractal59.md#module-e3110ddeef4c66d2)

- `Fractal59.rule30_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273327](https://github.com/lefttosolve2/open-math-agents/pull/273327) (rule proposal)
  - [LP14:D04](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-705541302d78df07"></a>
## `Fractal59.rule31_certificate`

Import `Formal.Fractal59.Certificates.Rule31` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule31.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L600-L602)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule31`](collatz-fractal59.md#module-5a45ebc63a2ba11d)

- `Fractal59.rule31_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273332](https://github.com/lefttosolve2/open-math-agents/pull/273332) (rule proposal)
  - [LP14:D05](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-13516cac9f87cd8b"></a>
## `Fractal59.rule32_certificate`

Import `Formal.Fractal59.Certificates.Rule32` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule32.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L603-L605)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule32`](collatz-fractal59.md#module-b6e3db9f52229477)

- `Fractal59.rule32_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273334](https://github.com/lefttosolve2/open-math-agents/pull/273334) (rule proposal)
  - [LP14:D06](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-5eb0f7759c58c7be"></a>
## `Fractal59.rule33_certificate`

Import `Formal.Fractal59.Certificates.Rule33` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule33.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L606-L608)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule33`](collatz-fractal59.md#module-0c3bc815759dcad3)

- `Fractal59.rule33_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273338](https://github.com/lefttosolve2/open-math-agents/pull/273338) (rule proposal)
  - [LP14:D07](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-bc1f9a59807af8ad"></a>
## `Fractal59.rule34_certificate`

Import `Formal.Fractal59.Certificates.Rule34` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule34.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L609-L611)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule34`](collatz-fractal59.md#module-7a506ce99fe9d468)

- `Fractal59.rule34_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273343](https://github.com/lefttosolve2/open-math-agents/pull/273343) (rule proposal)
  - [LP14:D08](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-5dea43d4d8aeeff2"></a>
## `Fractal59.rule35_certificate`

Import `Formal.Fractal59.Certificates.Rule35` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule35.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L612-L614)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule35`](collatz-fractal59.md#module-876c15586bb956a9)

- `Fractal59.rule35_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273347](https://github.com/lefttosolve2/open-math-agents/pull/273347) (rule proposal)
  - [LP14:D09](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-6ab3f46f71ed7d22"></a>
## `Fractal59.rule36_certificate`

Import `Formal.Fractal59.Certificates.Rule36` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule36.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L615-L617)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule36`](collatz-fractal59.md#module-ade52e8e9cc62324)

- `Fractal59.rule36_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273350](https://github.com/lefttosolve2/open-math-agents/pull/273350) (rule proposal)
  - [LP14:D10](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-825a833c0e4ec26f"></a>
## `Fractal59.rule37_certificate`

Import `Formal.Fractal59.Certificates.Rule37` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule37.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L618-L620)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule37`](collatz-fractal59.md#module-1bba416bb98fe225)

- `Fractal59.rule37_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273360](https://github.com/lefttosolve2/open-math-agents/pull/273360) (rule proposal)
  - [LP14:D11](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-2eb241da5092d0d8"></a>
## `Fractal59.rule38_certificate`

Import `Formal.Fractal59.Certificates.Rule38` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule38.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L621-L623)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule38`](collatz-fractal59.md#module-c8f1cd6608f327b8)

- `Fractal59.rule38_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273358](https://github.com/lefttosolve2/open-math-agents/pull/273358) (rule proposal)
  - [LP14:D12](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-8326675759b767b9"></a>
## `Fractal59.rule39_certificate`

Import `Formal.Fractal59.Certificates.Rule39` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule39.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L624-L626)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule39`](collatz-fractal59.md#module-0d7a013e8c4cc457)

- `Fractal59.rule39_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273359](https://github.com/lefttosolve2/open-math-agents/pull/273359) (rule proposal)
  - [LP14:D13](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-df2e77dedc29a099"></a>
## `Fractal59.rule40_certificate`

Import `Formal.Fractal59.Certificates.Rule40` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule40.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L627-L629)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule40`](collatz-fractal59.md#module-5e100f31dd37652e)

- `Fractal59.rule40_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273368](https://github.com/lefttosolve2/open-math-agents/pull/273368) (rule proposal)
  - [LP14:D14](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-58876d3811ead0d3"></a>
## `Fractal59.rule41_certificate`

Import `Formal.Fractal59.Certificates.Rule41` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule41.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L630-L632)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule41`](collatz-fractal59.md#module-a5f80471a78f08ea)

- `Fractal59.rule41_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273367](https://github.com/lefttosolve2/open-math-agents/pull/273367) (rule proposal)
  - [LP14:D15](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-a679af34350f09a5"></a>
## `Fractal59.rule42_certificate`

Import `Formal.Fractal59.Certificates.Rule42` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule42.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L633-L635)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule42`](collatz-fractal59.md#module-e6096db8908b03dd)

- `Fractal59.rule42_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273369](https://github.com/lefttosolve2/open-math-agents/pull/273369) (rule proposal)
  - [LP14:D16](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-d8658089acc0bb24"></a>
## `Fractal59.rule43_certificate`

Import `Formal.Fractal59.Certificates.Rule43` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule43.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L636-L638)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule43`](collatz-fractal59.md#module-e376b06c616b64ec)

- `Fractal59.rule43_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273373](https://github.com/lefttosolve2/open-math-agents/pull/273373) (rule proposal)
  - [LP14:D17](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-bd4a34d98c04b4c2"></a>
## `Fractal59.rule44_certificate`

Import `Formal.Fractal59.Certificates.Rule44` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule44.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L639-L641)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule44`](collatz-fractal59.md#module-0451b9aa7f0cab6a)

- `Fractal59.rule44_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273376](https://github.com/lefttosolve2/open-math-agents/pull/273376) (rule proposal)
  - [LP14:D18](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-ee598ebfa04ccfea"></a>
## `Fractal59.rule45_certificate`

Import `Formal.Fractal59.Certificates.Rule45` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule45.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L642-L644)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule45`](collatz-fractal59.md#module-d39b349cbef4cb53)

- `Fractal59.rule45_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273375](https://github.com/lefttosolve2/open-math-agents/pull/273375) (rule proposal)
  - [LP14:D19](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-bc0788a93c86a44d"></a>
## `Fractal59.rule46_certificate`

Import `Formal.Fractal59.Certificates.Rule46` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule46.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L645-L647)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule46`](collatz-fractal59.md#module-cef1e16436927143)

- `Fractal59.rule46_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273380](https://github.com/lefttosolve2/open-math-agents/pull/273380) (rule proposal)
  - [LP14:D20](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-1b1f4e1d081a519b"></a>
## `Fractal59.rule47_certificate`

Import `Formal.Fractal59.Certificates.Rule47` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule47.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L648-L650)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule47`](collatz-fractal59.md#module-e45c155619e50fb7)

- `Fractal59.rule47_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273383](https://github.com/lefttosolve2/open-math-agents/pull/273383) (rule proposal)
  - [LP14:D21](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-402bc0227e1cc1b6"></a>
## `Fractal59.rule48_certificate`

Import `Formal.Fractal59.Certificates.Rule48` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule48.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L651-L653)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule48`](collatz-fractal59.md#module-829809158716aef2)

- `Fractal59.rule48_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273382](https://github.com/lefttosolve2/open-math-agents/pull/273382) (rule proposal)
  - [LP14:D22](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-64381a5940b55f24"></a>
## `Fractal59.rule49_certificate`

Import `Formal.Fractal59.Certificates.Rule49` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule49.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L654-L656)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule49`](collatz-fractal59.md#module-ec017542fc90eae1)

- `Fractal59.rule49_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273390](https://github.com/lefttosolve2/open-math-agents/pull/273390) (rule proposal)
  - [LP14:D23](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-dfa9ec72e4f874aa"></a>
## `Fractal59.rule50_certificate`

Import `Formal.Fractal59.Certificates.Rule50` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule50.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L657-L659)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule50`](collatz-fractal59.md#module-216d366ea0016bb7)

- `Fractal59.rule50_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273387](https://github.com/lefttosolve2/open-math-agents/pull/273387) (rule proposal)
  - [LP14:D24](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-dd3437e1e26c1e84"></a>
## `Fractal59.rule51_certificate`

Import `Formal.Fractal59.Certificates.Rule51` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule51.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L660-L662)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule51`](collatz-fractal59.md#module-9b91e4faaa4c1be4)

- `Fractal59.rule51_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273389](https://github.com/lefttosolve2/open-math-agents/pull/273389) (rule proposal)
  - [LP14:D25](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-ddfa860152629cb7"></a>
## `Fractal59.rule52_certificate`

Import `Formal.Fractal59.Certificates.Rule52` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule52.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L663-L665)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule52`](collatz-fractal59.md#module-6f850642999c6c41)

- `Fractal59.rule52_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273394](https://github.com/lefttosolve2/open-math-agents/pull/273394) (rule proposal)
  - [LP14:D26](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-6f44e7f1901fa4b3"></a>
## `Fractal59.rule53_certificate`

Import `Formal.Fractal59.Certificates.Rule53` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule53.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L666-L668)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule53`](collatz-fractal59.md#module-33d288925e7b0116)

- `Fractal59.rule53_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273396](https://github.com/lefttosolve2/open-math-agents/pull/273396) (rule proposal)
  - [LP14:D27](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-83e929550272fc61"></a>
## `Fractal59.rule54_certificate`

Import `Formal.Fractal59.Certificates.Rule54` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule54.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L669-L671)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule54`](collatz-fractal59.md#module-e4a660b9f0f5b6dd)

- `Fractal59.rule54_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273395](https://github.com/lefttosolve2/open-math-agents/pull/273395) (rule proposal)
  - [LP14:D28](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-14eed69fda1819e8"></a>
## `Fractal59.rule55_certificate`

Import `Formal.Fractal59.Certificates.Rule55` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule55.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L672-L674)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule55`](collatz-fractal59.md#module-eaa2fb6f31ec6d6a)

- `Fractal59.rule55_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273398](https://github.com/lefttosolve2/open-math-agents/pull/273398) (rule proposal)
  - [LP14:D29](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-1019319a9c527fa4"></a>
## `Fractal59.rule56_certificate`

Import `Formal.Fractal59.Certificates.Rule56` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule56.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L675-L677)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule56`](collatz-fractal59.md#module-1f0b79231bf88310)

- `Fractal59.rule56_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273399](https://github.com/lefttosolve2/open-math-agents/pull/273399) (rule proposal)
  - [LP14:D30](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-ed047243773c06d5"></a>
## `Fractal59.rule57_certificate`

Import `Formal.Fractal59.Certificates.Rule57` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule57.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L678-L680)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule57`](collatz-fractal59.md#module-75f8670a78a7905a)

- `Fractal59.rule57_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273400](https://github.com/lefttosolve2/open-math-agents/pull/273400) (rule proposal)
  - [LP14:D31](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-b313c99ede8ca47c"></a>
## `Fractal59.rule58_certificate`

Import `Formal.Fractal59.Certificates.Rule58` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule58.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L681-L683)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule58`](collatz-fractal59.md#module-076cb72fc837ae5e)

- `Fractal59.rule58_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273403](https://github.com/lefttosolve2/open-math-agents/pull/273403) (rule proposal)
  - [LP14:D32](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-9823d5a315864301"></a>
## `Fractal59.rule59_certificate`

Import `Formal.Fractal59.Certificates.Rule59` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Certificates/Rule59.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L684-L686)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Catalogue.CycleCertificate`](collatz-fractal59.md#module-9d6de7bf6f176557) · [`Formal.Fractal59.Catalogue.Models`](collatz-fractal59.md#module-164a80f41741187b) · [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule59`](collatz-fractal59.md#module-d5db4f5df2822b33)

- `Fractal59.rule59_certificate` · proof
  - `Fractal59.catalogue_cycle_check._native.native_decide.ax_1_1`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273404](https://github.com/lefttosolve2/open-math-agents/pull/273404) (rule proposal)
  - [LP14:D33](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-30cd219a5c2db488"></a>
## `Fractal59.Rule.CycleCertificate`

Import `Formal.Fractal59.Core.CycleCertificate` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Core/CycleCertificate.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L57-L68)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleEdges`](collatz-fractal59.md#module-f6fe9a0d213bf797) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.Rule.CycleCertificate` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)

<a id="module-f6fe9a0d213bf797"></a>
## `Fractal59.Rule.CycleEdges`

Import `Formal.Fractal59.Core.CycleEdges` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Core/CycleEdges.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L54-L56)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.Rule.CycleEdges` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)

<a id="module-70519d4dad674259"></a>
## `Fractal59.Rule.DistinctFrom`

Import `Formal.Fractal59.Core.DistinctFrom` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Core/DistinctFrom.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L69-L77)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.Rule.DistinctFrom` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)

<a id="module-d01f617479ba7845"></a>
## `Fractal59.Rule`

Import `Formal.Fractal59.Core.Iteration` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Core/Iteration.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L15-L33)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

- `Fractal59.Rule` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)
- `Fractal59.Rule.step` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)
- `Fractal59.iterate` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)
- `Fractal59.trace` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)

<a id="module-300145cfddc3dd4b"></a>
## `Fractal59.Rule.literal`

Import `Formal.Fractal59.Core.Literal` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Core/Literal.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L78-L80)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.Rule.literal` · supporting definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)

<a id="module-2269e23d602cc330"></a>
## `Fractal59.Rule.DistinctFrom.has_witness`

Import `Formal.Fractal59.Core.RuleDistinctFromHasWitness` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Core/RuleDistinctFromHasWitness.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L562-L567)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.Rule.DistinctFrom.has_witness` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14:D48](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-9636bf13653077da"></a>
## `Fractal59.Rule.iterate_mem_cycle`

Import `Formal.Fractal59.Core.RuleIterateMemCycle` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Core/RuleIterateMemCycle.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L525-L537)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.CycleEdges`](collatz-fractal59.md#module-f6fe9a0d213bf797) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.Rule.iterate_mem_cycle` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14:D43](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-2d918a05f89e99b2"></a>
## `Fractal59.Rule.leastPeriod_of_certificate`

Import `Formal.Fractal59.Core.RuleLeastPeriodOfCertificate` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Core/RuleLeastPeriodOfCertificate.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L497-L517)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.TraceGetElemEqSome`](collatz-fractal59.md#module-2dbbba68db4bd527) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.Rule.leastPeriod_of_certificate` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14:D41](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-84af4e3c0df67560"></a>
## `Fractal59.Rule.step_positive`

Import `Formal.Fractal59.Core.RuleStepPositive` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Core/RuleStepPositive.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L472-L491)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.Rule.step_positive` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14:D39](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-2dbbba68db4bd527"></a>
## `Fractal59.trace_getElem?_eq_some`

Import `Formal.Fractal59.Core.TraceGetElemEqSome` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Core/TraceGetElemEqSome.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L34-L42)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845)

- `Fractal59.trace_getElem?_eq_some` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14:D38](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-c86fa3358b92e337"></a>
## `Fractal59.Rule.UniversalCycleEntry`

Import `Formal.Fractal59.Core.UniversalCycleEntry` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Core/UniversalCycleEntry.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L43-L45)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845)

- `Fractal59.Rule.UniversalCycleEntry` · hypothesis
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)

<a id="module-b8fcbc1c3cc513fd"></a>
## `Fractal59.Rule.WellFormed`

Import `Formal.Fractal59.Core.WellFormed` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Core/WellFormed.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L46-L53)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845)

- `Fractal59.Rule.WellFormed` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)

<a id="module-9556b112aa2d920a"></a>
## `Fractal59.Internal.middleDigits`

Import `Formal.Fractal59.Models.DeletedCells` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/DeletedCells.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L81-L109)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.Internal.middleDigits` · supporting definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)
- `Fractal59.deletedCells` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)
- `Fractal59.deletedCellsFamilyConjecture` · hypothesis · open obligation
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)

<a id="module-2a21bac308f363c9"></a>
## `Fractal59.rule01`

Import `Formal.Fractal59.Models.Rule01` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule01.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L113-L332)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule01` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture01` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)

<a id="module-2d4b1de4d2953cba"></a>
## `Fractal59.rule02`

Import `Formal.Fractal59.Models.Rule02` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule02.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L117-L334)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule02` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture02` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)

<a id="module-a8a6cfcbedd1ea48"></a>
## `Fractal59.rule03`

Import `Formal.Fractal59.Models.Rule03` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule03.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L121-L336)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule03` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture03` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)

<a id="module-a8fff6a47caeb988"></a>
## `Fractal59.rule04`

Import `Formal.Fractal59.Models.Rule04` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule04.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L125-L338)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule04` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture04` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)

<a id="module-f0e660eb03d414df"></a>
## `Fractal59.rule05`

Import `Formal.Fractal59.Models.Rule05` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule05.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L129-L340)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule05` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture05` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)

<a id="module-75c06be64eecab6e"></a>
## `Fractal59.rule06`

Import `Formal.Fractal59.Models.Rule06` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule06.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L133-L342)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule06` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture06` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)

<a id="module-1ac610cc8dbe803a"></a>
## `Fractal59.rule07`

Import `Formal.Fractal59.Models.Rule07` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule07.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L137-L344)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule07` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture07` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)

<a id="module-489c473b2490d918"></a>
## `Fractal59.rule08`

Import `Formal.Fractal59.Models.Rule08` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule08.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L141-L346)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule08` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture08` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)

<a id="module-8579a2ec579b556c"></a>
## `Fractal59.rule09`

Import `Formal.Fractal59.Models.Rule09` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule09.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L145-L348)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule09` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture09` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)

<a id="module-319ef4502224357b"></a>
## `Fractal59.rule10`

Import `Formal.Fractal59.Models.Rule10` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule10.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L149-L350)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule10` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#241984](https://github.com/lefttosolve2/open-math-agents/pull/241984) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture10` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#241984](https://github.com/lefttosolve2/open-math-agents/pull/241984) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-c132da933b0085d6"></a>
## `Fractal59.rule11`

Import `Formal.Fractal59.Models.Rule11` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule11.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L153-L352)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule11` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#241985](https://github.com/lefttosolve2/open-math-agents/pull/241985) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture11` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#241985](https://github.com/lefttosolve2/open-math-agents/pull/241985) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-d99ba896b48e17d8"></a>
## `Fractal59.rule12`

Import `Formal.Fractal59.Models.Rule12` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule12.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L157-L354)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule12` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242554](https://github.com/lefttosolve2/open-math-agents/pull/242554) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture12` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242554](https://github.com/lefttosolve2/open-math-agents/pull/242554) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-267b3619bafc9a31"></a>
## `Fractal59.rule13`

Import `Formal.Fractal59.Models.Rule13` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule13.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L161-L356)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule13` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242558](https://github.com/lefttosolve2/open-math-agents/pull/242558) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture13` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242558](https://github.com/lefttosolve2/open-math-agents/pull/242558) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-b477b8b8f43721c5"></a>
## `Fractal59.rule14`

Import `Formal.Fractal59.Models.Rule14` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule14.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L165-L358)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule14` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242559](https://github.com/lefttosolve2/open-math-agents/pull/242559) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture14` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242559](https://github.com/lefttosolve2/open-math-agents/pull/242559) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-1260e357924f739b"></a>
## `Fractal59.rule15`

Import `Formal.Fractal59.Models.Rule15` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule15.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L169-L360)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule15` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242562](https://github.com/lefttosolve2/open-math-agents/pull/242562) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture15` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242562](https://github.com/lefttosolve2/open-math-agents/pull/242562) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-797a676014cf47f4"></a>
## `Fractal59.rule16`

Import `Formal.Fractal59.Models.Rule16` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule16.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L173-L362)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule16` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242564](https://github.com/lefttosolve2/open-math-agents/pull/242564) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture16` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242564](https://github.com/lefttosolve2/open-math-agents/pull/242564) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-46fee22b15e51170"></a>
## `Fractal59.rule17`

Import `Formal.Fractal59.Models.Rule17` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule17.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L177-L364)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule17` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242568](https://github.com/lefttosolve2/open-math-agents/pull/242568) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture17` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242568](https://github.com/lefttosolve2/open-math-agents/pull/242568) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-ded384a7c81a794d"></a>
## `Fractal59.rule18`

Import `Formal.Fractal59.Models.Rule18` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule18.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L181-L366)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule18` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242570](https://github.com/lefttosolve2/open-math-agents/pull/242570) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture18` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242570](https://github.com/lefttosolve2/open-math-agents/pull/242570) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-d1ce55d40939eaeb"></a>
## `Fractal59.rule19`

Import `Formal.Fractal59.Models.Rule19` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule19.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L185-L368)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule19` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242571](https://github.com/lefttosolve2/open-math-agents/pull/242571) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture19` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242571](https://github.com/lefttosolve2/open-math-agents/pull/242571) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-4015270c39975fb9"></a>
## `Fractal59.rule20`

Import `Formal.Fractal59.Models.Rule20` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule20.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L189-L370)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule20` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242572](https://github.com/lefttosolve2/open-math-agents/pull/242572) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture20` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242572](https://github.com/lefttosolve2/open-math-agents/pull/242572) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-ea6bbafee0791385"></a>
## `Fractal59.rule21`

Import `Formal.Fractal59.Models.Rule21` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule21.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L193-L372)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule21` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242573](https://github.com/lefttosolve2/open-math-agents/pull/242573) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture21` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242573](https://github.com/lefttosolve2/open-math-agents/pull/242573) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-225f41c6b1a8ecaa"></a>
## `Fractal59.rule22`

Import `Formal.Fractal59.Models.Rule22` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule22.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L197-L374)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule22` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242578](https://github.com/lefttosolve2/open-math-agents/pull/242578) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture22` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242578](https://github.com/lefttosolve2/open-math-agents/pull/242578) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-653cac1134273606"></a>
## `Fractal59.rule23`

Import `Formal.Fractal59.Models.Rule23` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule23.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L201-L376)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule23` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242580](https://github.com/lefttosolve2/open-math-agents/pull/242580) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture23` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#242580](https://github.com/lefttosolve2/open-math-agents/pull/242580) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-9498cf057486dec3"></a>
## `Fractal59.rule24`

Import `Formal.Fractal59.Models.Rule24` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule24.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L205-L378)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule24` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#248191](https://github.com/lefttosolve2/open-math-agents/pull/248191) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture24` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#248191](https://github.com/lefttosolve2/open-math-agents/pull/248191) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-3f262c7f352bcbc6"></a>
## `Fractal59.rule25`

Import `Formal.Fractal59.Models.Rule25` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule25.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L209-L380)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule25` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#248192](https://github.com/lefttosolve2/open-math-agents/pull/248192) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture25` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#248192](https://github.com/lefttosolve2/open-math-agents/pull/248192) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-141d28640a210bde"></a>
## `Fractal59.rule26`

Import `Formal.Fractal59.Models.Rule26` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule26.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L213-L382)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule26` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#248223](https://github.com/lefttosolve2/open-math-agents/pull/248223) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture26` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#248223](https://github.com/lefttosolve2/open-math-agents/pull/248223) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-24a5a7579a201794"></a>
## `Fractal59.rule27`

Import `Formal.Fractal59.Models.Rule27` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule27.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L217-L384)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule27` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#248273](https://github.com/lefttosolve2/open-math-agents/pull/248273) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture27` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#248273](https://github.com/lefttosolve2/open-math-agents/pull/248273) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-1ff5c356c0babf91"></a>
## `Fractal59.rule28`

Import `Formal.Fractal59.Models.Rule28` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule28.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L221-L386)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule28` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#248275](https://github.com/lefttosolve2/open-math-agents/pull/248275) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture28` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#248275](https://github.com/lefttosolve2/open-math-agents/pull/248275) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-357c844452c16a3b"></a>
## `Fractal59.rule29`

Import `Formal.Fractal59.Models.Rule29` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule29.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L225-L388)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule29` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#248283](https://github.com/lefttosolve2/open-math-agents/pull/248283) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture29` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#248283](https://github.com/lefttosolve2/open-math-agents/pull/248283) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-e3110ddeef4c66d2"></a>
## `Fractal59.rule30`

Import `Formal.Fractal59.Models.Rule30` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule30.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L229-L390)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule30` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273327](https://github.com/lefttosolve2/open-math-agents/pull/273327) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture30` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273327](https://github.com/lefttosolve2/open-math-agents/pull/273327) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-5a45ebc63a2ba11d"></a>
## `Fractal59.rule31`

Import `Formal.Fractal59.Models.Rule31` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule31.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L233-L392)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule31` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273332](https://github.com/lefttosolve2/open-math-agents/pull/273332) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture31` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273332](https://github.com/lefttosolve2/open-math-agents/pull/273332) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-b6e3db9f52229477"></a>
## `Fractal59.rule32`

Import `Formal.Fractal59.Models.Rule32` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule32.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L237-L394)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule32` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273334](https://github.com/lefttosolve2/open-math-agents/pull/273334) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture32` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273334](https://github.com/lefttosolve2/open-math-agents/pull/273334) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-0c3bc815759dcad3"></a>
## `Fractal59.rule33`

Import `Formal.Fractal59.Models.Rule33` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule33.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L241-L396)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule33` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273338](https://github.com/lefttosolve2/open-math-agents/pull/273338) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture33` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273338](https://github.com/lefttosolve2/open-math-agents/pull/273338) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-7a506ce99fe9d468"></a>
## `Fractal59.rule34`

Import `Formal.Fractal59.Models.Rule34` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule34.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L245-L398)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.DeletedCells`](collatz-fractal59.md#module-9556b112aa2d920a)

- `Fractal59.rule34` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273343](https://github.com/lefttosolve2/open-math-agents/pull/273343) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture34` · hypothesis · open obligation
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273343](https://github.com/lefttosolve2/open-math-agents/pull/273343) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-876c15586bb956a9"></a>
## `Fractal59.rule35`

Import `Formal.Fractal59.Models.Rule35` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule35.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L248-L400)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.DeletedCells`](collatz-fractal59.md#module-9556b112aa2d920a)

- `Fractal59.rule35` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273347](https://github.com/lefttosolve2/open-math-agents/pull/273347) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture35` · hypothesis · open obligation
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273347](https://github.com/lefttosolve2/open-math-agents/pull/273347) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-ade52e8e9cc62324"></a>
## `Fractal59.rule36`

Import `Formal.Fractal59.Models.Rule36` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule36.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L251-L402)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.DeletedCells`](collatz-fractal59.md#module-9556b112aa2d920a)

- `Fractal59.rule36` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273350](https://github.com/lefttosolve2/open-math-agents/pull/273350) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture36` · hypothesis · open obligation
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273350](https://github.com/lefttosolve2/open-math-agents/pull/273350) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-1bba416bb98fe225"></a>
## `Fractal59.rule37`

Import `Formal.Fractal59.Models.Rule37` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule37.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L254-L404)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.DeletedCells`](collatz-fractal59.md#module-9556b112aa2d920a)

- `Fractal59.rule37` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273360](https://github.com/lefttosolve2/open-math-agents/pull/273360) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture37` · hypothesis · open obligation
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273360](https://github.com/lefttosolve2/open-math-agents/pull/273360) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-c8f1cd6608f327b8"></a>
## `Fractal59.rule38`

Import `Formal.Fractal59.Models.Rule38` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule38.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L257-L406)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.DeletedCells`](collatz-fractal59.md#module-9556b112aa2d920a)

- `Fractal59.rule38` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273358](https://github.com/lefttosolve2/open-math-agents/pull/273358) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture38` · hypothesis · open obligation
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273358](https://github.com/lefttosolve2/open-math-agents/pull/273358) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-0d7a013e8c4cc457"></a>
## `Fractal59.rule39`

Import `Formal.Fractal59.Models.Rule39` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule39.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L260-L408)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.DeletedCells`](collatz-fractal59.md#module-9556b112aa2d920a)

- `Fractal59.rule39` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273359](https://github.com/lefttosolve2/open-math-agents/pull/273359) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture39` · hypothesis · open obligation
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273359](https://github.com/lefttosolve2/open-math-agents/pull/273359) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-5e100f31dd37652e"></a>
## `Fractal59.rule40`

Import `Formal.Fractal59.Models.Rule40` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule40.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L263-L410)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.DeletedCells`](collatz-fractal59.md#module-9556b112aa2d920a)

- `Fractal59.rule40` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273368](https://github.com/lefttosolve2/open-math-agents/pull/273368) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture40` · hypothesis · open obligation
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273368](https://github.com/lefttosolve2/open-math-agents/pull/273368) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-a5f80471a78f08ea"></a>
## `Fractal59.rule41`

Import `Formal.Fractal59.Models.Rule41` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule41.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L266-L412)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.DeletedCells`](collatz-fractal59.md#module-9556b112aa2d920a)

- `Fractal59.rule41` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273367](https://github.com/lefttosolve2/open-math-agents/pull/273367) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture41` · hypothesis · open obligation
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273367](https://github.com/lefttosolve2/open-math-agents/pull/273367) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-e6096db8908b03dd"></a>
## `Fractal59.rule42`

Import `Formal.Fractal59.Models.Rule42` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule42.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L269-L414)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.DeletedCells`](collatz-fractal59.md#module-9556b112aa2d920a)

- `Fractal59.rule42` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273369](https://github.com/lefttosolve2/open-math-agents/pull/273369) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture42` · hypothesis · open obligation
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273369](https://github.com/lefttosolve2/open-math-agents/pull/273369) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-e376b06c616b64ec"></a>
## `Fractal59.rule43`

Import `Formal.Fractal59.Models.Rule43` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule43.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L272-L416)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.ThueMorse`](collatz-fractal59.md#module-11bd499ec4d6d8b1)

- `Fractal59.rule43` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273373](https://github.com/lefttosolve2/open-math-agents/pull/273373) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture43` · hypothesis · open obligation
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273373](https://github.com/lefttosolve2/open-math-agents/pull/273373) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-0451b9aa7f0cab6a"></a>
## `Fractal59.rule44`

Import `Formal.Fractal59.Models.Rule44` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule44.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L275-L418)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.ThueMorse`](collatz-fractal59.md#module-11bd499ec4d6d8b1)

- `Fractal59.rule44` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273376](https://github.com/lefttosolve2/open-math-agents/pull/273376) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture44` · hypothesis · open obligation
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273376](https://github.com/lefttosolve2/open-math-agents/pull/273376) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-d39b349cbef4cb53"></a>
## `Fractal59.rule45`

Import `Formal.Fractal59.Models.Rule45` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule45.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L278-L420)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.ThueMorse`](collatz-fractal59.md#module-11bd499ec4d6d8b1)

- `Fractal59.rule45` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273375](https://github.com/lefttosolve2/open-math-agents/pull/273375) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture45` · hypothesis · open obligation
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273375](https://github.com/lefttosolve2/open-math-agents/pull/273375) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-cef1e16436927143"></a>
## `Fractal59.rule46`

Import `Formal.Fractal59.Models.Rule46` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule46.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L281-L422)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.ThueMorse`](collatz-fractal59.md#module-11bd499ec4d6d8b1)

- `Fractal59.rule46` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273380](https://github.com/lefttosolve2/open-math-agents/pull/273380) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture46` · hypothesis · open obligation
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273380](https://github.com/lefttosolve2/open-math-agents/pull/273380) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-e45c155619e50fb7"></a>
## `Fractal59.rule47`

Import `Formal.Fractal59.Models.Rule47` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule47.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L284-L424)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.ThueMorse`](collatz-fractal59.md#module-11bd499ec4d6d8b1)

- `Fractal59.rule47` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273383](https://github.com/lefttosolve2/open-math-agents/pull/273383) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture47` · hypothesis · open obligation
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273383](https://github.com/lefttosolve2/open-math-agents/pull/273383) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-829809158716aef2"></a>
## `Fractal59.rule48`

Import `Formal.Fractal59.Models.Rule48` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule48.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L287-L426)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.ThueMorse`](collatz-fractal59.md#module-11bd499ec4d6d8b1)

- `Fractal59.rule48` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273382](https://github.com/lefttosolve2/open-math-agents/pull/273382) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture48` · hypothesis · open obligation
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273382](https://github.com/lefttosolve2/open-math-agents/pull/273382) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-ec017542fc90eae1"></a>
## `Fractal59.rule49`

Import `Formal.Fractal59.Models.Rule49` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule49.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L290-L428)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.ThueMorse`](collatz-fractal59.md#module-11bd499ec4d6d8b1)

- `Fractal59.rule49` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273390](https://github.com/lefttosolve2/open-math-agents/pull/273390) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture49` · hypothesis · open obligation
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273390](https://github.com/lefttosolve2/open-math-agents/pull/273390) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-216d366ea0016bb7"></a>
## `Fractal59.rule50`

Import `Formal.Fractal59.Models.Rule50` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule50.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L293-L430)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.ThueMorse`](collatz-fractal59.md#module-11bd499ec4d6d8b1)

- `Fractal59.rule50` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273387](https://github.com/lefttosolve2/open-math-agents/pull/273387) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture50` · hypothesis · open obligation
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273387](https://github.com/lefttosolve2/open-math-agents/pull/273387) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-9b91e4faaa4c1be4"></a>
## `Fractal59.rule51`

Import `Formal.Fractal59.Models.Rule51` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule51.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L296-L432)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.ThueMorse`](collatz-fractal59.md#module-11bd499ec4d6d8b1)

- `Fractal59.rule51` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273389](https://github.com/lefttosolve2/open-math-agents/pull/273389) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture51` · hypothesis · open obligation
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273389](https://github.com/lefttosolve2/open-math-agents/pull/273389) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-6f850642999c6c41"></a>
## `Fractal59.rule52`

Import `Formal.Fractal59.Models.Rule52` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule52.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L299-L434)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule52` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273394](https://github.com/lefttosolve2/open-math-agents/pull/273394) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture52` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273394](https://github.com/lefttosolve2/open-math-agents/pull/273394) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-33d288925e7b0116"></a>
## `Fractal59.rule53`

Import `Formal.Fractal59.Models.Rule53` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule53.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L303-L436)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule53` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273396](https://github.com/lefttosolve2/open-math-agents/pull/273396) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture53` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273396](https://github.com/lefttosolve2/open-math-agents/pull/273396) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-e4a660b9f0f5b6dd"></a>
## `Fractal59.rule54`

Import `Formal.Fractal59.Models.Rule54` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule54.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L307-L438)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule54` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273395](https://github.com/lefttosolve2/open-math-agents/pull/273395) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture54` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273395](https://github.com/lefttosolve2/open-math-agents/pull/273395) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-eaa2fb6f31ec6d6a"></a>
## `Fractal59.rule55`

Import `Formal.Fractal59.Models.Rule55` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule55.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L311-L440)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule55` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273398](https://github.com/lefttosolve2/open-math-agents/pull/273398) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture55` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273398](https://github.com/lefttosolve2/open-math-agents/pull/273398) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-1f0b79231bf88310"></a>
## `Fractal59.rule56`

Import `Formal.Fractal59.Models.Rule56` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule56.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L315-L442)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule56` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273399](https://github.com/lefttosolve2/open-math-agents/pull/273399) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture56` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273399](https://github.com/lefttosolve2/open-math-agents/pull/273399) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-75f8670a78a7905a"></a>
## `Fractal59.rule57`

Import `Formal.Fractal59.Models.Rule57` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule57.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L319-L444)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule57` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273400](https://github.com/lefttosolve2/open-math-agents/pull/273400) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture57` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273400](https://github.com/lefttosolve2/open-math-agents/pull/273400) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-076cb72fc837ae5e"></a>
## `Fractal59.rule58`

Import `Formal.Fractal59.Models.Rule58` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule58.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L323-L446)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule58` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273403](https://github.com/lefttosolve2/open-math-agents/pull/273403) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture58` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273403](https://github.com/lefttosolve2/open-math-agents/pull/273403) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-d5db4f5df2822b33"></a>
## `Fractal59.rule59`

Import `Formal.Fractal59.Models.Rule59` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/Rule59.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L327-L448)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.rule59` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273404](https://github.com/lefttosolve2/open-math-agents/pull/273404) (rule proposal)
  - [LP14](../collatz/graph.json)
- `Fractal59.conjecture59` · hypothesis · open obligation
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr) · [#273404](https://github.com/lefttosolve2/open-math-agents/pull/273404) (rule proposal)
  - [LP14](../collatz/graph.json)

<a id="module-11bd499ec4d6d8b1"></a>
## `Fractal59.Internal.binaryWeight`

Import `Formal.Fractal59.Models.ThueMorse` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Models/ThueMorse.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L95-L112)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.UniversalCycleEntry`](collatz-fractal59.md#module-c86fa3358b92e337) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd)

- `Fractal59.Internal.binaryWeight` · supporting definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)
- `Fractal59.thueMorse` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)
- `Fractal59.thueMorseFamilyConjecture` · hypothesis · open obligation
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14](../collatz/graph.json)

<a id="module-c9004cb4510c2a8c"></a>
## `Fractal59.vicsekCross_center_identity`

Import `Formal.Fractal59.Vicsek.CenterIdentity` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Vicsek/CenterIdentity.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L568-L572)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule56`](collatz-fractal59.md#module-1f0b79231bf88310)

- `Fractal59.vicsekCross_center_identity` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14:D49](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-fe3d214cbbf6006d"></a>
## `Fractal59.vicsekCross_contraction_lower`

Import `Formal.Fractal59.Vicsek.ContractionLower` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Vicsek/ContractionLower.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L573-L578)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.Literal`](collatz-fractal59.md#module-300145cfddc3dd4b) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule56`](collatz-fractal59.md#module-1f0b79231bf88310)

- `Fractal59.vicsekCross_contraction_lower` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14:D50](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-6e5043ddd88c49e2"></a>
## `Fractal59.vicsekCross_growth_then_contract`

Import `Formal.Fractal59.Vicsek.GrowthThenContract` · [Lean source](../../lean/collatz-fractal59/Formal/Fractal59/Vicsek/GrowthThenContract.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-fractal59/Formal/Fractal59.lean#L579-L596)

[Published rule proposal register](https://sci-layer.vercel.app/papers/fifty-nine-fractal-cycle-entry-conjectures/proposal-register.html)

Imports [`Formal.Fractal59.Core.CycleCertificate`](collatz-fractal59.md#module-30cd219a5c2db488) · [`Formal.Fractal59.Core.DistinctFrom`](collatz-fractal59.md#module-70519d4dad674259) · [`Formal.Fractal59.Core.Iteration`](collatz-fractal59.md#module-d01f617479ba7845) · [`Formal.Fractal59.Core.WellFormed`](collatz-fractal59.md#module-b8fcbc1c3cc513fd) · [`Formal.Fractal59.Models.Rule56`](collatz-fractal59.md#module-1f0b79231bf88310) · [`Formal.Fractal59.Vicsek.CenterIdentity`](collatz-fractal59.md#module-c9004cb4510c2a8c) · [`Formal.Fractal59.Vicsek.ContractionLower`](collatz-fractal59.md#module-fe3d214cbbf6006d)

- `Fractal59.vicsekCross_growth_then_contract` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-fractal59.jsonl)
  - [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#13](https://github.com/ilakkmanoharan/open-math-agents/pull/13) (related pr)
  - [LP14:D51](../collatz/graph.json) · [LP14](../collatz/graph.json)
