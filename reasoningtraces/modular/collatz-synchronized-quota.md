# collatz-synchronized-quota

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

[Modular catalogue](README.md) · [Collatz research dependency graph](../collatz/graph.json)

<a id="module-fa6800a4ae42bcb5"></a>
## `CollatzQuota.exact_stopping_time`

Import `Solution.Bounds.ExactStoppingTime` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Bounds/ExactStoppingTime.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L369-L392)

Imports [`Solution.Bounds.ShortcutClock`](collatz-synchronized-quota.md#module-ee299fc443c990d0) · [`Solution.Dynamics.CycleClosed`](collatz-synchronized-quota.md#module-9574c76fa00e4f00) · [`Solution.Dynamics.Iterate`](collatz-synchronized-quota.md#module-c6f0bffd5b817196) · [`Solution.Dynamics.IterateAdd`](collatz-synchronized-quota.md#module-f3732169f54cf616) · [`Solution.Dynamics.Ordinary`](collatz-synchronized-quota.md#module-61f8a4ab30197a87) · [`Solution.Dynamics.OrdinaryPrefix`](collatz-synchronized-quota.md#module-10cb4e8222a0f8a1) · [`Solution.Encoding.Digit`](collatz-synchronized-quota.md#module-2f3310242f4b3d26) · [`Solution.Encoding.Seed`](collatz-synchronized-quota.md#module-e2919482f35d480e) · [`Solution.Encoding.Weight`](collatz-synchronized-quota.md#module-a458d65bfad49e1b)

- `CollatzQuota.exact_stopping_time` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-05236db544827889"></a>
## `CollatzQuota.odd_step_quota`

Import `Solution.Bounds.OddStepQuota` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Bounds/OddStepQuota.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L352-L359)

Imports [`Solution.Bounds.SixStepQuota`](collatz-synchronized-quota.md#module-5ce1fa4d5d8842c4) · [`Solution.Dynamics.OddCount`](collatz-synchronized-quota.md#module-f5a9f0b77d161b3d) · [`Solution.Encoding.Digit`](collatz-synchronized-quota.md#module-2f3310242f4b3d26) · [`Solution.Encoding.Seed`](collatz-synchronized-quota.md#module-e2919482f35d480e)

- `CollatzQuota.odd_step_quota` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-ee299fc443c990d0"></a>
## `CollatzQuota.shortcut_clock`

Import `Solution.Bounds.ShortcutClock` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Bounds/ShortcutClock.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L298-L314)

Imports [`Solution.Dynamics.Iterate`](collatz-synchronized-quota.md#module-c6f0bffd5b817196) · [`Solution.Dynamics.IterateAdd`](collatz-synchronized-quota.md#module-f3732169f54cf616) · [`Solution.Dynamics.OddCount`](collatz-synchronized-quota.md#module-f5a9f0b77d161b3d) · [`Solution.Dynamics.OddCountAdd`](collatz-synchronized-quota.md#module-a82d7f203ef93741) · [`Solution.Dynamics.Shortcut`](collatz-synchronized-quota.md#module-19bc353f0105bfc4) · [`Solution.Encoding.Cost`](collatz-synchronized-quota.md#module-8718b8c3656fe2a4) · [`Solution.Encoding.Digit`](collatz-synchronized-quota.md#module-2f3310242f4b3d26) · [`Solution.Encoding.Seed`](collatz-synchronized-quota.md#module-e2919482f35d480e) · [`Solution.Encoding.SeedValid`](collatz-synchronized-quota.md#module-c75f68b80d725638) · [`Solution.Encoding.Weight`](collatz-synchronized-quota.md#module-a458d65bfad49e1b) · [`Solution.Inverse.Child`](collatz-synchronized-quota.md#module-6f52780b4ee98703) · [`Solution.Inverse.ChildSpec`](collatz-synchronized-quota.md#module-822f3b1e4938ea46)

- `CollatzQuota.shortcut_clock` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-5ce1fa4d5d8842c4"></a>
## `CollatzQuota.six_step_quota`

Import `Solution.Bounds.SixStepQuota` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Bounds/SixStepQuota.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L315-L351)

Imports [`Solution.Dynamics.Iterate`](collatz-synchronized-quota.md#module-c6f0bffd5b817196) · [`Solution.Dynamics.OddCount`](collatz-synchronized-quota.md#module-f5a9f0b77d161b3d) · [`Solution.Dynamics.OddCountAdd`](collatz-synchronized-quota.md#module-a82d7f203ef93741) · [`Solution.Dynamics.Shortcut`](collatz-synchronized-quota.md#module-19bc353f0105bfc4) · [`Solution.Encoding.Cost`](collatz-synchronized-quota.md#module-8718b8c3656fe2a4) · [`Solution.Encoding.Digit`](collatz-synchronized-quota.md#module-2f3310242f4b3d26) · [`Solution.Encoding.Seed`](collatz-synchronized-quota.md#module-e2919482f35d480e) · [`Solution.Encoding.SeedValid`](collatz-synchronized-quota.md#module-c75f68b80d725638) · [`Solution.Inverse.Child`](collatz-synchronized-quota.md#module-6f52780b4ee98703) · [`Solution.Inverse.ChildSpec`](collatz-synchronized-quota.md#module-822f3b1e4938ea46)

- `CollatzQuota.six_step_quota` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-09006e676e9019b8"></a>
## `CollatzQuota.stopping_time_bound`

Import `Solution.Bounds.StoppingTimeBound` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Bounds/StoppingTimeBound.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L442-L453)

Imports [`Solution.Bounds.ExactStoppingTime`](collatz-synchronized-quota.md#module-fa6800a4ae42bcb5) · [`Solution.Dynamics.Iterate`](collatz-synchronized-quota.md#module-c6f0bffd5b817196) · [`Solution.Dynamics.Ordinary`](collatz-synchronized-quota.md#module-61f8a4ab30197a87) · [`Solution.Encoding.Cost`](collatz-synchronized-quota.md#module-8718b8c3656fe2a4) · [`Solution.Encoding.Digit`](collatz-synchronized-quota.md#module-2f3310242f4b3d26) · [`Solution.Encoding.Seed`](collatz-synchronized-quota.md#module-e2919482f35d480e) · [`Solution.Encoding.Weight`](collatz-synchronized-quota.md#module-a458d65bfad49e1b)

- `CollatzQuota.stopping_time_bound` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-9574c76fa00e4f00"></a>
## `CollatzQuota.Internal.cycle_closed`

Import `Solution.Dynamics.CycleClosed` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Dynamics/CycleClosed.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L360-L368)

Imports [`Solution.Dynamics.Iterate`](collatz-synchronized-quota.md#module-c6f0bffd5b817196) · [`Solution.Dynamics.Ordinary`](collatz-synchronized-quota.md#module-61f8a4ab30197a87)

- `CollatzQuota.Internal.cycle_closed` · proof
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-c6f0bffd5b817196"></a>
## `CollatzQuota.iterate`

Import `Solution.Dynamics.Iterate` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Dynamics/Iterate.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L25-L28)

- `CollatzQuota.iterate` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-f3732169f54cf616"></a>
## `CollatzQuota.Internal.iterate_add`

Import `Solution.Dynamics.IterateAdd` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Dynamics/IterateAdd.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L67-L72)

Imports [`Solution.Dynamics.Iterate`](collatz-synchronized-quota.md#module-c6f0bffd5b817196)

- `CollatzQuota.Internal.iterate_add` · proof
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-f5a9f0b77d161b3d"></a>
## `CollatzQuota.oddCount`

Import `Solution.Dynamics.OddCount` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Dynamics/OddCount.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L29-L32)

Imports [`Solution.Dynamics.Iterate`](collatz-synchronized-quota.md#module-c6f0bffd5b817196) · [`Solution.Dynamics.Shortcut`](collatz-synchronized-quota.md#module-19bc353f0105bfc4)

- `CollatzQuota.oddCount` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-a82d7f203ef93741"></a>
## `CollatzQuota.Internal.oddCount_add`

Import `Solution.Dynamics.OddCountAdd` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Dynamics/OddCountAdd.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L73-L83)

Imports [`Solution.Dynamics.Iterate`](collatz-synchronized-quota.md#module-c6f0bffd5b817196) · [`Solution.Dynamics.IterateAdd`](collatz-synchronized-quota.md#module-f3732169f54cf616) · [`Solution.Dynamics.OddCount`](collatz-synchronized-quota.md#module-f5a9f0b77d161b3d) · [`Solution.Dynamics.Shortcut`](collatz-synchronized-quota.md#module-19bc353f0105bfc4)

- `CollatzQuota.Internal.oddCount_add` · proof
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-61f8a4ab30197a87"></a>
## `CollatzQuota.ordinary`

Import `Solution.Dynamics.Ordinary` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Dynamics/Ordinary.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L22-L24)

- `CollatzQuota.ordinary` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-10cb4e8222a0f8a1"></a>
## `CollatzQuota.Internal.ordinary_prefix`

Import `Solution.Dynamics.OrdinaryPrefix` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Dynamics/OrdinaryPrefix.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L84-L108)

Imports [`Solution.Dynamics.Iterate`](collatz-synchronized-quota.md#module-c6f0bffd5b817196) · [`Solution.Dynamics.IterateAdd`](collatz-synchronized-quota.md#module-f3732169f54cf616) · [`Solution.Dynamics.OddCount`](collatz-synchronized-quota.md#module-f5a9f0b77d161b3d) · [`Solution.Dynamics.Ordinary`](collatz-synchronized-quota.md#module-61f8a4ab30197a87) · [`Solution.Dynamics.Shortcut`](collatz-synchronized-quota.md#module-19bc353f0105bfc4)

- `CollatzQuota.Internal.ordinary_prefix` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-1ec1d08e4736473c"></a>
## `CollatzQuota.Internal.pow_le`

Import `Solution.Dynamics.PowLe` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Dynamics/PowLe.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L150-L161)

- `CollatzQuota.Internal.pow_le` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-b18f43301a3fbc8b"></a>
## `CollatzQuota.Internal.pow_lt`

Import `Solution.Dynamics.PowLt` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Dynamics/PowLt.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L162-L167)

Imports [`Solution.Dynamics.PowLe`](collatz-synchronized-quota.md#module-1ec1d08e4736473c)

- `CollatzQuota.Internal.pow_lt` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-19bc353f0105bfc4"></a>
## `CollatzQuota.shortcut`

Import `Solution.Dynamics.Shortcut` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Dynamics/Shortcut.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L19-L21)

- `CollatzQuota.shortcut` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-8718b8c3656fe2a4"></a>
## `CollatzQuota.cost`

Import `Solution.Encoding.Cost` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Encoding/Cost.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L55-L58)

Imports [`Solution.Encoding.Digit`](collatz-synchronized-quota.md#module-2f3310242f4b3d26)

- `CollatzQuota.cost` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-2f3310242f4b3d26"></a>
## `CollatzQuota.Digit`

Import `Solution.Encoding.Digit` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Encoding/Digit.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L33-L36)

- `CollatzQuota.Digit` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-717a042405433bc2"></a>
## `CollatzQuota.lower_size`

Import `Solution.Encoding.LowerSize` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Encoding/LowerSize.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L429-L441)

Imports [`Solution.Encoding.Digit`](collatz-synchronized-quota.md#module-2f3310242f4b3d26) · [`Solution.Encoding.Seed`](collatz-synchronized-quota.md#module-e2919482f35d480e) · [`Solution.Encoding.SeedValid`](collatz-synchronized-quota.md#module-c75f68b80d725638) · [`Solution.Inverse.Child`](collatz-synchronized-quota.md#module-6f52780b4ee98703) · [`Solution.Inverse.ChildSpec`](collatz-synchronized-quota.md#module-822f3b1e4938ea46)

- `CollatzQuota.lower_size` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-e2919482f35d480e"></a>
## `CollatzQuota.seed`

Import `Solution.Encoding.Seed` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Encoding/Seed.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L59-L62)

Imports [`Solution.Encoding.Digit`](collatz-synchronized-quota.md#module-2f3310242f4b3d26) · [`Solution.Inverse.Child`](collatz-synchronized-quota.md#module-6f52780b4ee98703)

- `CollatzQuota.seed` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-c75f68b80d725638"></a>
## `CollatzQuota.Internal.seed_valid`

Import `Solution.Encoding.SeedValid` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Encoding/SeedValid.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L291-L297)

Imports [`Solution.Encoding.Digit`](collatz-synchronized-quota.md#module-2f3310242f4b3d26) · [`Solution.Encoding.Seed`](collatz-synchronized-quota.md#module-e2919482f35d480e) · [`Solution.Inverse.Child`](collatz-synchronized-quota.md#module-6f52780b4ee98703) · [`Solution.Inverse.ChildSpec`](collatz-synchronized-quota.md#module-822f3b1e4938ea46)

- `CollatzQuota.Internal.seed_valid` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-3ac2c6c5ff6973f4"></a>
## `CollatzQuota.seeds_distinct`

Import `Solution.Encoding.SeedsDistinct` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Encoding/SeedsDistinct.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L393-L412)

Imports [`Solution.Encoding.Digit`](collatz-synchronized-quota.md#module-2f3310242f4b3d26) · [`Solution.Encoding.Seed`](collatz-synchronized-quota.md#module-e2919482f35d480e) · [`Solution.Encoding.SeedValid`](collatz-synchronized-quota.md#module-c75f68b80d725638) · [`Solution.Inverse.Child`](collatz-synchronized-quota.md#module-6f52780b4ee98703) · [`Solution.Inverse.ChildInjective`](collatz-synchronized-quota.md#module-605f5f8aec8fd338) · [`Solution.Inverse.ChildSpec`](collatz-synchronized-quota.md#module-822f3b1e4938ea46)

- `CollatzQuota.seeds_distinct` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-a458d65bfad49e1b"></a>
## `CollatzQuota.weight`

Import `Solution.Encoding.Weight` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Encoding/Weight.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L63-L66)

Imports [`Solution.Encoding.Cost`](collatz-synchronized-quota.md#module-8718b8c3656fe2a4) · [`Solution.Encoding.Digit`](collatz-synchronized-quota.md#module-2f3310242f4b3d26)

- `CollatzQuota.weight` · definition
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-7d2579e5ab8ef636"></a>
## `CollatzQuota.weighted_size`

Import `Solution.Encoding.WeightedSize` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Encoding/WeightedSize.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L413-L428)

Imports [`Solution.Encoding.Cost`](collatz-synchronized-quota.md#module-8718b8c3656fe2a4) · [`Solution.Encoding.Digit`](collatz-synchronized-quota.md#module-2f3310242f4b3d26) · [`Solution.Encoding.Seed`](collatz-synchronized-quota.md#module-e2919482f35d480e) · [`Solution.Encoding.SeedValid`](collatz-synchronized-quota.md#module-c75f68b80d725638) · [`Solution.Encoding.Weight`](collatz-synchronized-quota.md#module-a458d65bfad49e1b) · [`Solution.Inverse.Child`](collatz-synchronized-quota.md#module-6f52780b4ee98703) · [`Solution.Inverse.ChildSpec`](collatz-synchronized-quota.md#module-822f3b1e4938ea46)

- `CollatzQuota.weighted_size` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-6f52780b4ee98703"></a>
## `CollatzQuota.child`

Import `Solution.Inverse.Child` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Inverse/Child.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L50-L54)

Imports [`Solution.Encoding.Digit`](collatz-synchronized-quota.md#module-2f3310242f4b3d26) · [`Solution.Inverse.Exponent`](collatz-synchronized-quota.md#module-eab24e66d267f1b7) · [`Solution.Inverse.OddChild`](collatz-synchronized-quota.md#module-7e135944ed8d9013)

- `CollatzQuota.child` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-605f5f8aec8fd338"></a>
## `CollatzQuota.Internal.child_injective`

Import `Solution.Inverse.ChildInjective` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Inverse/ChildInjective.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L258-L290)

Imports [`Solution.Dynamics.PowLt`](collatz-synchronized-quota.md#module-b18f43301a3fbc8b) · [`Solution.Encoding.Digit`](collatz-synchronized-quota.md#module-2f3310242f4b3d26) · [`Solution.Inverse.Child`](collatz-synchronized-quota.md#module-6f52780b4ee98703) · [`Solution.Inverse.ChildSpec`](collatz-synchronized-quota.md#module-822f3b1e4938ea46) · [`Solution.Inverse.Exponent`](collatz-synchronized-quota.md#module-eab24e66d267f1b7) · [`Solution.Inverse.ExponentOrder`](collatz-synchronized-quota.md#module-f1be5312820291a3) · [`Solution.Inverse.ExponentValid`](collatz-synchronized-quota.md#module-246d05e71f8fb904) · [`Solution.Inverse.OddChildSpec`](collatz-synchronized-quota.md#module-e64f56faa00a8077)

- `CollatzQuota.Internal.child_injective` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-822f3b1e4938ea46"></a>
## `CollatzQuota.Internal.child_spec`

Import `Solution.Inverse.ChildSpec` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Inverse/ChildSpec.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L234-L257)

Imports [`Solution.Dynamics.Iterate`](collatz-synchronized-quota.md#module-c6f0bffd5b817196) · [`Solution.Dynamics.OddCount`](collatz-synchronized-quota.md#module-f5a9f0b77d161b3d) · [`Solution.Dynamics.Shortcut`](collatz-synchronized-quota.md#module-19bc353f0105bfc4) · [`Solution.Encoding.Cost`](collatz-synchronized-quota.md#module-8718b8c3656fe2a4) · [`Solution.Encoding.Digit`](collatz-synchronized-quota.md#module-2f3310242f4b3d26) · [`Solution.Inverse.Child`](collatz-synchronized-quota.md#module-6f52780b4ee98703) · [`Solution.Inverse.Exponent`](collatz-synchronized-quota.md#module-eab24e66d267f1b7) · [`Solution.Inverse.ExponentValid`](collatz-synchronized-quota.md#module-246d05e71f8fb904) · [`Solution.Inverse.OddChild`](collatz-synchronized-quota.md#module-7e135944ed8d9013) · [`Solution.Inverse.OddChildSpec`](collatz-synchronized-quota.md#module-e64f56faa00a8077) · [`Solution.Inverse.Padding`](collatz-synchronized-quota.md#module-3237a1a6d98da909)

- `CollatzQuota.Internal.child_spec` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-eab24e66d267f1b7"></a>
## `CollatzQuota.exponent`

Import `Solution.Inverse.Exponent` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Inverse/Exponent.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L37-L46)

- `CollatzQuota.exponent` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-f1be5312820291a3"></a>
## `CollatzQuota.Internal.exponent_order`

Import `Solution.Inverse.ExponentOrder` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Inverse/ExponentOrder.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L143-L149)

Imports [`Solution.Inverse.Exponent`](collatz-synchronized-quota.md#module-eab24e66d267f1b7)

- `CollatzQuota.Internal.exponent_order` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-246d05e71f8fb904"></a>
## `CollatzQuota.Internal.exponent_valid`

Import `Solution.Inverse.ExponentValid` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Inverse/ExponentValid.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L134-L142)

Imports [`Solution.Inverse.Exponent`](collatz-synchronized-quota.md#module-eab24e66d267f1b7)

- `CollatzQuota.Internal.exponent_valid` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-7e135944ed8d9013"></a>
## `CollatzQuota.oddChild`

Import `Solution.Inverse.OddChild` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Inverse/OddChild.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L47-L49)

- `CollatzQuota.oddChild` · definition
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-e64f56faa00a8077"></a>
## `CollatzQuota.Internal.odd_child_spec`

Import `Solution.Inverse.OddChildSpec` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Inverse/OddChildSpec.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L168-L233)

Imports [`Solution.Dynamics.Iterate`](collatz-synchronized-quota.md#module-c6f0bffd5b817196) · [`Solution.Dynamics.IterateAdd`](collatz-synchronized-quota.md#module-f3732169f54cf616) · [`Solution.Dynamics.OddCount`](collatz-synchronized-quota.md#module-f5a9f0b77d161b3d) · [`Solution.Dynamics.OddCountAdd`](collatz-synchronized-quota.md#module-a82d7f203ef93741) · [`Solution.Dynamics.PowLe`](collatz-synchronized-quota.md#module-1ec1d08e4736473c) · [`Solution.Dynamics.Shortcut`](collatz-synchronized-quota.md#module-19bc353f0105bfc4) · [`Solution.Inverse.OddChild`](collatz-synchronized-quota.md#module-7e135944ed8d9013) · [`Solution.Inverse.Padding`](collatz-synchronized-quota.md#module-3237a1a6d98da909)

- `CollatzQuota.Internal.odd_child_spec` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)

<a id="module-3237a1a6d98da909"></a>
## `CollatzQuota.Internal.padding`

Import `Solution.Inverse.Padding` · [Lean source](../../lean/collatz-synchronized-quota/Solution/Inverse/Padding.lean)

[Pinned research source](https://github.com/ilakkmanoharan/lemmalib/blob/4a67367ec79a6e82581c59f3a0f2cc7c241a4e2a/lean/collatz-synchronized-quota/Solution.lean#L109-L133)

Imports [`Solution.Dynamics.Iterate`](collatz-synchronized-quota.md#module-c6f0bffd5b817196) · [`Solution.Dynamics.IterateAdd`](collatz-synchronized-quota.md#module-f3732169f54cf616) · [`Solution.Dynamics.OddCount`](collatz-synchronized-quota.md#module-f5a9f0b77d161b3d) · [`Solution.Dynamics.OddCountAdd`](collatz-synchronized-quota.md#module-a82d7f203ef93741) · [`Solution.Dynamics.Shortcut`](collatz-synchronized-quota.md#module-19bc353f0105bfc4)

- `CollatzQuota.Internal.padding` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-synchronized-quota.jsonl)
  - [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14)
  - [#14](https://github.com/ilakkmanoharan/open-math-agents/pull/14) (source pr) · [#35](https://github.com/ilakkmanoharan/LemmaPilot/pull/35) (source pr) · [#1](https://github.com/ilakkmanoharan/collatz-finite-odd-window/pull/1) (related pr) · [#289230](https://github.com/lefttosolve2/open-math-agents/pull/289230) (related pr) · [#291503](https://github.com/lefttosolve2/open-math-agents/pull/291503) (graph related pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr) · [#291916](https://github.com/lefttosolve2/open-math-agents/pull/291916) (graph related pr)
  - [R2.H2.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [R1.H1.R1.H1.R1.H2.R2](../collatz/graph.json)
