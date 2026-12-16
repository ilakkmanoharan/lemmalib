# collatz-archive-components

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

[Modular catalogue](README.md) · [Collatz research dependency graph](../collatz/graph.json)

<a id="module-346e81b16672cb3f"></a>
## `CollatzFourBlock.allowed`

Import `CollatzArchive.FourBlockRigidity.Allowed` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FourBlockRigidity/Allowed.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L20-L22)

- `CollatzFourBlock.allowed` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i)
  - [#18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18) (related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (graph related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (source pr)
  - [LP6](../collatz/graph.json)

<a id="module-122f8c064243ea52"></a>
## `CollatzFourBlock.allowed_odd`

Import `CollatzArchive.FourBlockRigidity.AllowedOdd` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FourBlockRigidity/AllowedOdd.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L61-L64)

Imports [`CollatzArchive.FourBlockRigidity.Allowed`](collatz-archive-components.md#module-346e81b16672cb3f)

- `CollatzFourBlock.allowed_odd` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i)
  - [#18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18) (related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (graph related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (source pr)
  - [LP6](../collatz/graph.json)

<a id="module-9480dc8d6523fbf1"></a>
## `CollatzFourBlock.block`

Import `CollatzArchive.FourBlockRigidity.Block` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FourBlockRigidity/Block.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L23-L24)

Imports [`CollatzArchive.FourBlockRigidity.Shortcut`](collatz-archive-components.md#module-3bff0fb3d6901e47)

- `CollatzFourBlock.block` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i)
  - [#18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18) (related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (graph related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (source pr)
  - [LP6](../collatz/graph.json)

<a id="module-63d83ca1b5b5ee91"></a>
## `CollatzFourBlock.block_formula`

Import `CollatzArchive.FourBlockRigidity.BlockFormula` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FourBlockRigidity/BlockFormula.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L49-L57)

Imports [`CollatzArchive.FourBlockRigidity.Shortcut`](collatz-archive-components.md#module-3bff0fb3d6901e47) · [`CollatzArchive.FourBlockRigidity.Allowed`](collatz-archive-components.md#module-346e81b16672cb3f) · [`CollatzArchive.FourBlockRigidity.Block`](collatz-archive-components.md#module-9480dc8d6523fbf1) · [`CollatzArchive.FourBlockRigidity.Multiplier`](collatz-archive-components.md#module-27655581c821b054) · [`CollatzArchive.FourBlockRigidity.IterateLift`](collatz-archive-components.md#module-fcf3b1153530a0e6)

- `CollatzFourBlock.block_formula` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i)
  - [#18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18) (related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (graph related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (source pr)
  - [LP6](../collatz/graph.json)

<a id="module-81b640c66cfd8bf9"></a>
## `CollatzFourBlock.block_values`

Import `CollatzArchive.FourBlockRigidity.BlockValues` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FourBlockRigidity/BlockValues.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L58-L60)

Imports [`CollatzArchive.FourBlockRigidity.Block`](collatz-archive-components.md#module-9480dc8d6523fbf1)

- `CollatzFourBlock.block_values` · proof
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i)
  - [#18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18) (related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (graph related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (source pr)
  - [LP6](../collatz/graph.json)

<a id="module-142b6b8720f560a5"></a>
## `CollatzFourBlock.final_gap`

Import `CollatzArchive.FourBlockRigidity.FinalGap` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FourBlockRigidity/FinalGap.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L71-L75)

Imports [`CollatzArchive.FourBlockRigidity.Allowed`](collatz-archive-components.md#module-346e81b16672cb3f)

- `CollatzFourBlock.final_gap` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i)
  - [#18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18) (related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (graph related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (source pr)
  - [LP6](../collatz/graph.json)

<a id="module-fcf3b1153530a0e6"></a>
## `CollatzFourBlock.iterate_lift`

Import `CollatzArchive.FourBlockRigidity.IterateLift` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FourBlockRigidity/IterateLift.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L39-L48)

Imports [`CollatzArchive.FourBlockRigidity.Shortcut`](collatz-archive-components.md#module-3bff0fb3d6901e47) · [`CollatzArchive.FourBlockRigidity.Multiplier`](collatz-archive-components.md#module-27655581c821b054) · [`CollatzArchive.FourBlockRigidity.ShortcutLift`](collatz-archive-components.md#module-17d7ff016af9d178)

- `CollatzFourBlock.iterate_lift` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i)
  - [#18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18) (related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (graph related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (source pr)
  - [LP6](../collatz/graph.json)

<a id="module-1cd6317c3a2f425f"></a>
## `CollatzFourBlock.lifted_residues`

Import `CollatzArchive.FourBlockRigidity.LiftedResidues` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FourBlockRigidity/LiftedResidues.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L65-L70)

Imports [`CollatzArchive.FourBlockRigidity.Allowed`](collatz-archive-components.md#module-346e81b16672cb3f) · [`CollatzArchive.FourBlockRigidity.Block`](collatz-archive-components.md#module-9480dc8d6523fbf1) · [`CollatzArchive.FourBlockRigidity.BlockFormula`](collatz-archive-components.md#module-63d83ca1b5b5ee91) · [`CollatzArchive.FourBlockRigidity.BlockValues`](collatz-archive-components.md#module-81b640c66cfd8bf9)

- `CollatzFourBlock.lifted_residues` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i)
  - [#18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18) (related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (graph related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (source pr)
  - [LP6](../collatz/graph.json)

<a id="module-5e7e96db3b3de258"></a>
## `CollatzFourBlock.midpoint_propagates`

Import `CollatzArchive.FourBlockRigidity.MidpointPropagates` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FourBlockRigidity/MidpointPropagates.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L76-L96)

Imports [`CollatzArchive.FourBlockRigidity.Allowed`](collatz-archive-components.md#module-346e81b16672cb3f) · [`CollatzArchive.FourBlockRigidity.Block`](collatz-archive-components.md#module-9480dc8d6523fbf1) · [`CollatzArchive.FourBlockRigidity.Survives`](collatz-archive-components.md#module-5b061e8bce07be0c) · [`CollatzArchive.FourBlockRigidity.BlockFormula`](collatz-archive-components.md#module-63d83ca1b5b5ee91) · [`CollatzArchive.FourBlockRigidity.AllowedOdd`](collatz-archive-components.md#module-122f8c064243ea52) · [`CollatzArchive.FourBlockRigidity.LiftedResidues`](collatz-archive-components.md#module-1cd6317c3a2f425f)

- `CollatzFourBlock.midpoint_propagates` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v) | [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e)
  - [#18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18) (related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (graph related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (source pr)
  - [LP6:D02](../collatz/graph.json)

<a id="module-27655581c821b054"></a>
## `CollatzFourBlock.multiplier`

Import `CollatzArchive.FourBlockRigidity.Multiplier` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FourBlockRigidity/Multiplier.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L29-L32)

Imports [`CollatzArchive.FourBlockRigidity.Shortcut`](collatz-archive-components.md#module-3bff0fb3d6901e47)

- `CollatzFourBlock.multiplier` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i)
  - [#18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18) (related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (graph related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (source pr)
  - [LP6](../collatz/graph.json)

<a id="module-2383feb8cd8a6256"></a>
## `CollatzFourBlock.no_infinite_surviving_progression`

Import `CollatzArchive.FourBlockRigidity.NoInfiniteSurvivingProgression` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FourBlockRigidity/NoInfiniteSurvivingProgression.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L115-L127)

Imports [`CollatzArchive.FourBlockRigidity.Survives`](collatz-archive-components.md#module-5b061e8bce07be0c) · [`CollatzArchive.FourBlockRigidity.SurvivingProgressionGap`](collatz-archive-components.md#module-e58d4112db2dabaf)

- `CollatzFourBlock.no_infinite_surviving_progression` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v) | [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e)
  - [#18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18) (related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (graph related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (source pr)
  - [LP6:D04](../collatz/graph.json)

<a id="module-3bff0fb3d6901e47"></a>
## `CollatzFourBlock.shortcut`

Import `CollatzArchive.FourBlockRigidity.Shortcut` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FourBlockRigidity/Shortcut.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L18-L19)

- `CollatzFourBlock.shortcut` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i)
  - [#18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18) (related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (graph related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (source pr)
  - [LP6](../collatz/graph.json)

<a id="module-17d7ff016af9d178"></a>
## `CollatzFourBlock.shortcut_lift`

Import `CollatzArchive.FourBlockRigidity.ShortcutLift` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FourBlockRigidity/ShortcutLift.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L33-L38)

Imports [`CollatzArchive.FourBlockRigidity.Shortcut`](collatz-archive-components.md#module-3bff0fb3d6901e47)

- `CollatzFourBlock.shortcut_lift` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i)
  - [#18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18) (related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (graph related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (source pr)
  - [LP6](../collatz/graph.json)

<a id="module-5b061e8bce07be0c"></a>
## `CollatzFourBlock.survives`

Import `CollatzArchive.FourBlockRigidity.Survives` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FourBlockRigidity/Survives.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L25-L28)

Imports [`CollatzArchive.FourBlockRigidity.Allowed`](collatz-archive-components.md#module-346e81b16672cb3f) · [`CollatzArchive.FourBlockRigidity.Block`](collatz-archive-components.md#module-9480dc8d6523fbf1)

- `CollatzFourBlock.survives` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i)
  - [#18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18) (related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (graph related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (source pr)
  - [LP6](../collatz/graph.json)

<a id="module-e58d4112db2dabaf"></a>
## `CollatzFourBlock.surviving_progression_gap`

Import `CollatzArchive.FourBlockRigidity.SurvivingProgressionGap` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FourBlockRigidity/SurvivingProgressionGap.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/8eca5a20431a137ea2ccc88fa8451e26dcafb1a7/research/collatz-four-block-rigidity/FourBlockRigidity.lean#L97-L114)

Imports [`CollatzArchive.FourBlockRigidity.Allowed`](collatz-archive-components.md#module-346e81b16672cb3f) · [`CollatzArchive.FourBlockRigidity.Block`](collatz-archive-components.md#module-9480dc8d6523fbf1) · [`CollatzArchive.FourBlockRigidity.Survives`](collatz-archive-components.md#module-5b061e8bce07be0c) · [`CollatzArchive.FourBlockRigidity.FinalGap`](collatz-archive-components.md#module-142b6b8720f560a5) · [`CollatzArchive.FourBlockRigidity.MidpointPropagates`](collatz-archive-components.md#module-5e7e96db3b3de258)

- `CollatzFourBlock.surviving_progression_gap` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v) | [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e)
  - [#18](https://github.com/ilakkmanoharan/LemmaPilot/pull/18) (related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (graph related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (source pr)
  - [LP6:D03](../collatz/graph.json)

<a id="module-bb57661e299f0756"></a>
## `CollatzFrontierDelay.allEarlyDeficitsPositive`

Import `CollatzArchive.FrontierDelay.AllEarlyDeficitsPositive` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/AllEarlyDeficitsPositive.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L235-L259)

Imports [`CollatzArchive.FrontierDelay.EvenCount`](collatz-archive-components.md#module-597e9108b7abbd2b) · [`CollatzArchive.FrontierDelay.Count0`](collatz-archive-components.md#module-c12eab30bd842523) · [`CollatzArchive.FrontierDelay.Count1`](collatz-archive-components.md#module-5a02f1e2675b3994) · [`CollatzArchive.FrontierDelay.Count2`](collatz-archive-components.md#module-c4483f3821750c76) · [`CollatzArchive.FrontierDelay.Count3`](collatz-archive-components.md#module-0d1df21aa9a73199) · [`CollatzArchive.FrontierDelay.Count4`](collatz-archive-components.md#module-b83b934a28027cbd) · [`CollatzArchive.FrontierDelay.Count5`](collatz-archive-components.md#module-f1911c0f60653c68) · [`CollatzArchive.FrontierDelay.Count6`](collatz-archive-components.md#module-1d6a218cb3ff0bed) · [`CollatzArchive.FrontierDelay.Count7`](collatz-archive-components.md#module-1940c97edaf2c2c0) · [`CollatzArchive.FrontierDelay.Count8`](collatz-archive-components.md#module-9a9d1823094b1d70) · [`CollatzArchive.FrontierDelay.Count9`](collatz-archive-components.md#module-3e196967f4cf489a) · [`CollatzArchive.FrontierDelay.Count10`](collatz-archive-components.md#module-24475f999acfe26f) · [`CollatzArchive.FrontierDelay.Count11`](collatz-archive-components.md#module-c8e474cf81cfd7bf) · [`CollatzArchive.FrontierDelay.Count12`](collatz-archive-components.md#module-d704a817c6bb52cd) · [`CollatzArchive.FrontierDelay.Count13`](collatz-archive-components.md#module-44ee2bccbda5d935) · [`CollatzArchive.FrontierDelay.Count14`](collatz-archive-components.md#module-d4894859e4861f93) · [`CollatzArchive.FrontierDelay.Count15`](collatz-archive-components.md#module-8cbe612ee2df59a7) · [`CollatzArchive.FrontierDelay.Count16`](collatz-archive-components.md#module-b97560df9003e0c8) · [`CollatzArchive.FrontierDelay.Count17`](collatz-archive-components.md#module-c392bb6bd0359640) · [`CollatzArchive.FrontierDelay.Count18`](collatz-archive-components.md#module-324499afe142d0c2) · [`CollatzArchive.FrontierDelay.Count19`](collatz-archive-components.md#module-45de022dabcdd3a3)

- `CollatzFrontierDelay.allEarlyDeficitsPositive` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-c12eab30bd842523"></a>
## `CollatzFrontierDelay.count0`

Import `CollatzArchive.FrontierDelay.Count0` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/Count0.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L19-L21)

Imports [`CollatzArchive.FrontierDelay.EvenCount`](collatz-archive-components.md#module-597e9108b7abbd2b)

- `CollatzFrontierDelay.count0` · proof
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-5a02f1e2675b3994"></a>
## `CollatzFrontierDelay.count1`

Import `CollatzArchive.FrontierDelay.Count1` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/Count1.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L28-L32)

Imports [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.EvenCount`](collatz-archive-components.md#module-597e9108b7abbd2b) · [`CollatzArchive.FrontierDelay.State0`](collatz-archive-components.md#module-89e578e87de776bf) · [`CollatzArchive.FrontierDelay.Count0`](collatz-archive-components.md#module-c12eab30bd842523)

- `CollatzFrontierDelay.count1` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-24475f999acfe26f"></a>
## `CollatzFrontierDelay.count10`

Import `CollatzArchive.FrontierDelay.Count10` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/Count10.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L127-L131)

Imports [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.EvenCount`](collatz-archive-components.md#module-597e9108b7abbd2b) · [`CollatzArchive.FrontierDelay.State9`](collatz-archive-components.md#module-f3f74cd1b42e3094) · [`CollatzArchive.FrontierDelay.Count9`](collatz-archive-components.md#module-3e196967f4cf489a)

- `CollatzFrontierDelay.count10` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-c8e474cf81cfd7bf"></a>
## `CollatzFrontierDelay.count11`

Import `CollatzArchive.FrontierDelay.Count11` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/Count11.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L138-L142)

Imports [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.EvenCount`](collatz-archive-components.md#module-597e9108b7abbd2b) · [`CollatzArchive.FrontierDelay.State10`](collatz-archive-components.md#module-681e5f6654e37986) · [`CollatzArchive.FrontierDelay.Count10`](collatz-archive-components.md#module-24475f999acfe26f)

- `CollatzFrontierDelay.count11` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-d704a817c6bb52cd"></a>
## `CollatzFrontierDelay.count12`

Import `CollatzArchive.FrontierDelay.Count12` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/Count12.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L149-L153)

Imports [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.EvenCount`](collatz-archive-components.md#module-597e9108b7abbd2b) · [`CollatzArchive.FrontierDelay.State11`](collatz-archive-components.md#module-5b457b72bad00920) · [`CollatzArchive.FrontierDelay.Count11`](collatz-archive-components.md#module-c8e474cf81cfd7bf)

- `CollatzFrontierDelay.count12` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-44ee2bccbda5d935"></a>
## `CollatzFrontierDelay.count13`

Import `CollatzArchive.FrontierDelay.Count13` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/Count13.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L160-L164)

Imports [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.EvenCount`](collatz-archive-components.md#module-597e9108b7abbd2b) · [`CollatzArchive.FrontierDelay.State12`](collatz-archive-components.md#module-36a482e4844679b2) · [`CollatzArchive.FrontierDelay.Count12`](collatz-archive-components.md#module-d704a817c6bb52cd)

- `CollatzFrontierDelay.count13` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-d4894859e4861f93"></a>
## `CollatzFrontierDelay.count14`

Import `CollatzArchive.FrontierDelay.Count14` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/Count14.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L171-L175)

Imports [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.EvenCount`](collatz-archive-components.md#module-597e9108b7abbd2b) · [`CollatzArchive.FrontierDelay.State13`](collatz-archive-components.md#module-73a88c1867d0ddb8) · [`CollatzArchive.FrontierDelay.Count13`](collatz-archive-components.md#module-44ee2bccbda5d935)

- `CollatzFrontierDelay.count14` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-8cbe612ee2df59a7"></a>
## `CollatzFrontierDelay.count15`

Import `CollatzArchive.FrontierDelay.Count15` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/Count15.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L182-L186)

Imports [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.EvenCount`](collatz-archive-components.md#module-597e9108b7abbd2b) · [`CollatzArchive.FrontierDelay.State14`](collatz-archive-components.md#module-447820a56a3710e8) · [`CollatzArchive.FrontierDelay.Count14`](collatz-archive-components.md#module-d4894859e4861f93)

- `CollatzFrontierDelay.count15` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-b97560df9003e0c8"></a>
## `CollatzFrontierDelay.count16`

Import `CollatzArchive.FrontierDelay.Count16` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/Count16.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L193-L197)

Imports [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.EvenCount`](collatz-archive-components.md#module-597e9108b7abbd2b) · [`CollatzArchive.FrontierDelay.State15`](collatz-archive-components.md#module-7eae08bbb811a8b5) · [`CollatzArchive.FrontierDelay.Count15`](collatz-archive-components.md#module-8cbe612ee2df59a7)

- `CollatzFrontierDelay.count16` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-c392bb6bd0359640"></a>
## `CollatzFrontierDelay.count17`

Import `CollatzArchive.FrontierDelay.Count17` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/Count17.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L204-L208)

Imports [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.EvenCount`](collatz-archive-components.md#module-597e9108b7abbd2b) · [`CollatzArchive.FrontierDelay.State16`](collatz-archive-components.md#module-fd49016a4251be26) · [`CollatzArchive.FrontierDelay.Count16`](collatz-archive-components.md#module-b97560df9003e0c8)

- `CollatzFrontierDelay.count17` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-324499afe142d0c2"></a>
## `CollatzFrontierDelay.count18`

Import `CollatzArchive.FrontierDelay.Count18` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/Count18.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L215-L219)

Imports [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.EvenCount`](collatz-archive-components.md#module-597e9108b7abbd2b) · [`CollatzArchive.FrontierDelay.State17`](collatz-archive-components.md#module-37b1ad3686f4227e) · [`CollatzArchive.FrontierDelay.Count17`](collatz-archive-components.md#module-c392bb6bd0359640)

- `CollatzFrontierDelay.count18` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-45de022dabcdd3a3"></a>
## `CollatzFrontierDelay.count19`

Import `CollatzArchive.FrontierDelay.Count19` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/Count19.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L226-L230)

Imports [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.EvenCount`](collatz-archive-components.md#module-597e9108b7abbd2b) · [`CollatzArchive.FrontierDelay.State18`](collatz-archive-components.md#module-073468d155f8b0f8) · [`CollatzArchive.FrontierDelay.Count18`](collatz-archive-components.md#module-324499afe142d0c2)

- `CollatzFrontierDelay.count19` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-c4483f3821750c76"></a>
## `CollatzFrontierDelay.count2`

Import `CollatzArchive.FrontierDelay.Count2` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/Count2.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L39-L43)

Imports [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.EvenCount`](collatz-archive-components.md#module-597e9108b7abbd2b) · [`CollatzArchive.FrontierDelay.State1`](collatz-archive-components.md#module-56ba755db98dc7f2) · [`CollatzArchive.FrontierDelay.Count1`](collatz-archive-components.md#module-5a02f1e2675b3994)

- `CollatzFrontierDelay.count2` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-0d1df21aa9a73199"></a>
## `CollatzFrontierDelay.count3`

Import `CollatzArchive.FrontierDelay.Count3` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/Count3.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L50-L54)

Imports [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.EvenCount`](collatz-archive-components.md#module-597e9108b7abbd2b) · [`CollatzArchive.FrontierDelay.State2`](collatz-archive-components.md#module-885fe830d4e8bde7) · [`CollatzArchive.FrontierDelay.Count2`](collatz-archive-components.md#module-c4483f3821750c76)

- `CollatzFrontierDelay.count3` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-b83b934a28027cbd"></a>
## `CollatzFrontierDelay.count4`

Import `CollatzArchive.FrontierDelay.Count4` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/Count4.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L61-L65)

Imports [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.EvenCount`](collatz-archive-components.md#module-597e9108b7abbd2b) · [`CollatzArchive.FrontierDelay.State3`](collatz-archive-components.md#module-8a90c7f5d9f1e96d) · [`CollatzArchive.FrontierDelay.Count3`](collatz-archive-components.md#module-0d1df21aa9a73199)

- `CollatzFrontierDelay.count4` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-f1911c0f60653c68"></a>
## `CollatzFrontierDelay.count5`

Import `CollatzArchive.FrontierDelay.Count5` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/Count5.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L72-L76)

Imports [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.EvenCount`](collatz-archive-components.md#module-597e9108b7abbd2b) · [`CollatzArchive.FrontierDelay.State4`](collatz-archive-components.md#module-ec0ac294ecad0153) · [`CollatzArchive.FrontierDelay.Count4`](collatz-archive-components.md#module-b83b934a28027cbd)

- `CollatzFrontierDelay.count5` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-1d6a218cb3ff0bed"></a>
## `CollatzFrontierDelay.count6`

Import `CollatzArchive.FrontierDelay.Count6` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/Count6.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L83-L87)

Imports [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.EvenCount`](collatz-archive-components.md#module-597e9108b7abbd2b) · [`CollatzArchive.FrontierDelay.State5`](collatz-archive-components.md#module-8e346c06e68d5a8a) · [`CollatzArchive.FrontierDelay.Count5`](collatz-archive-components.md#module-f1911c0f60653c68)

- `CollatzFrontierDelay.count6` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-1940c97edaf2c2c0"></a>
## `CollatzFrontierDelay.count7`

Import `CollatzArchive.FrontierDelay.Count7` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/Count7.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L94-L98)

Imports [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.EvenCount`](collatz-archive-components.md#module-597e9108b7abbd2b) · [`CollatzArchive.FrontierDelay.State6`](collatz-archive-components.md#module-6685daef5eaf94ff) · [`CollatzArchive.FrontierDelay.Count6`](collatz-archive-components.md#module-1d6a218cb3ff0bed)

- `CollatzFrontierDelay.count7` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-9a9d1823094b1d70"></a>
## `CollatzFrontierDelay.count8`

Import `CollatzArchive.FrontierDelay.Count8` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/Count8.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L105-L109)

Imports [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.EvenCount`](collatz-archive-components.md#module-597e9108b7abbd2b) · [`CollatzArchive.FrontierDelay.State7`](collatz-archive-components.md#module-4cea596d49215db8) · [`CollatzArchive.FrontierDelay.Count7`](collatz-archive-components.md#module-1940c97edaf2c2c0)

- `CollatzFrontierDelay.count8` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-3e196967f4cf489a"></a>
## `CollatzFrontierDelay.count9`

Import `CollatzArchive.FrontierDelay.Count9` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/Count9.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L116-L120)

Imports [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.EvenCount`](collatz-archive-components.md#module-597e9108b7abbd2b) · [`CollatzArchive.FrontierDelay.State8`](collatz-archive-components.md#module-bebb88239cd66bb1) · [`CollatzArchive.FrontierDelay.Count8`](collatz-archive-components.md#module-9a9d1823094b1d70)

- `CollatzFrontierDelay.count9` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-13aa74795a80d3bd"></a>
## `CollatzFrontierDelay.deficitAt19`

Import `CollatzArchive.FrontierDelay.DeficitAt19` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/DeficitAt19.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L231-L234)

Imports [`CollatzArchive.FrontierDelay.EvenCount`](collatz-archive-components.md#module-597e9108b7abbd2b) · [`CollatzArchive.FrontierDelay.Count19`](collatz-archive-components.md#module-45de022dabcdd3a3)

- `CollatzFrontierDelay.deficitAt19` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-597e9108b7abbd2b"></a>
## `CollatzFrontierDelay.evenCount`

Import `CollatzArchive.FrontierDelay.EvenCount` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/EvenCount.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L12-L15)

Imports [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78)

- `CollatzFrontierDelay.evenCount` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-1f4d4124ef4c3d78"></a>
## `CollatzFrontierDelay.iterate`

Import `CollatzArchive.FrontierDelay.Iterate` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/Iterate.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L8-L11)

Imports [`CollatzArchive.FrontierDelay.Ordinary`](collatz-archive-components.md#module-ec89605521cd3c00)

- `CollatzFrontierDelay.iterate` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-ec89605521cd3c00"></a>
## `CollatzFrontierDelay.ordinary`

Import `CollatzArchive.FrontierDelay.Ordinary` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/Ordinary.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L5-L7)

- `CollatzFrontierDelay.ordinary` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-89e578e87de776bf"></a>
## `CollatzFrontierDelay.state0`

Import `CollatzArchive.FrontierDelay.State0` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/State0.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L16-L18)

Imports [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78)

- `CollatzFrontierDelay.state0` · proof
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-56ba755db98dc7f2"></a>
## `CollatzFrontierDelay.state1`

Import `CollatzArchive.FrontierDelay.State1` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/State1.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L22-L27)

Imports [`CollatzArchive.FrontierDelay.Ordinary`](collatz-archive-components.md#module-ec89605521cd3c00) · [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.State0`](collatz-archive-components.md#module-89e578e87de776bf)

- `CollatzFrontierDelay.state1` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-681e5f6654e37986"></a>
## `CollatzFrontierDelay.state10`

Import `CollatzArchive.FrontierDelay.State10` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/State10.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L121-L126)

Imports [`CollatzArchive.FrontierDelay.Ordinary`](collatz-archive-components.md#module-ec89605521cd3c00) · [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.State9`](collatz-archive-components.md#module-f3f74cd1b42e3094)

- `CollatzFrontierDelay.state10` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-5b457b72bad00920"></a>
## `CollatzFrontierDelay.state11`

Import `CollatzArchive.FrontierDelay.State11` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/State11.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L132-L137)

Imports [`CollatzArchive.FrontierDelay.Ordinary`](collatz-archive-components.md#module-ec89605521cd3c00) · [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.State10`](collatz-archive-components.md#module-681e5f6654e37986)

- `CollatzFrontierDelay.state11` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-36a482e4844679b2"></a>
## `CollatzFrontierDelay.state12`

Import `CollatzArchive.FrontierDelay.State12` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/State12.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L143-L148)

Imports [`CollatzArchive.FrontierDelay.Ordinary`](collatz-archive-components.md#module-ec89605521cd3c00) · [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.State11`](collatz-archive-components.md#module-5b457b72bad00920)

- `CollatzFrontierDelay.state12` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-73a88c1867d0ddb8"></a>
## `CollatzFrontierDelay.state13`

Import `CollatzArchive.FrontierDelay.State13` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/State13.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L154-L159)

Imports [`CollatzArchive.FrontierDelay.Ordinary`](collatz-archive-components.md#module-ec89605521cd3c00) · [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.State12`](collatz-archive-components.md#module-36a482e4844679b2)

- `CollatzFrontierDelay.state13` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-447820a56a3710e8"></a>
## `CollatzFrontierDelay.state14`

Import `CollatzArchive.FrontierDelay.State14` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/State14.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L165-L170)

Imports [`CollatzArchive.FrontierDelay.Ordinary`](collatz-archive-components.md#module-ec89605521cd3c00) · [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.State13`](collatz-archive-components.md#module-73a88c1867d0ddb8)

- `CollatzFrontierDelay.state14` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-7eae08bbb811a8b5"></a>
## `CollatzFrontierDelay.state15`

Import `CollatzArchive.FrontierDelay.State15` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/State15.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L176-L181)

Imports [`CollatzArchive.FrontierDelay.Ordinary`](collatz-archive-components.md#module-ec89605521cd3c00) · [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.State14`](collatz-archive-components.md#module-447820a56a3710e8)

- `CollatzFrontierDelay.state15` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-fd49016a4251be26"></a>
## `CollatzFrontierDelay.state16`

Import `CollatzArchive.FrontierDelay.State16` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/State16.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L187-L192)

Imports [`CollatzArchive.FrontierDelay.Ordinary`](collatz-archive-components.md#module-ec89605521cd3c00) · [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.State15`](collatz-archive-components.md#module-7eae08bbb811a8b5)

- `CollatzFrontierDelay.state16` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-37b1ad3686f4227e"></a>
## `CollatzFrontierDelay.state17`

Import `CollatzArchive.FrontierDelay.State17` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/State17.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L198-L203)

Imports [`CollatzArchive.FrontierDelay.Ordinary`](collatz-archive-components.md#module-ec89605521cd3c00) · [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.State16`](collatz-archive-components.md#module-fd49016a4251be26)

- `CollatzFrontierDelay.state17` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-073468d155f8b0f8"></a>
## `CollatzFrontierDelay.state18`

Import `CollatzArchive.FrontierDelay.State18` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/State18.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L209-L214)

Imports [`CollatzArchive.FrontierDelay.Ordinary`](collatz-archive-components.md#module-ec89605521cd3c00) · [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.State17`](collatz-archive-components.md#module-37b1ad3686f4227e)

- `CollatzFrontierDelay.state18` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-556499ab16f1603c"></a>
## `CollatzFrontierDelay.state19`

Import `CollatzArchive.FrontierDelay.State19` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/State19.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L220-L225)

Imports [`CollatzArchive.FrontierDelay.Ordinary`](collatz-archive-components.md#module-ec89605521cd3c00) · [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.State18`](collatz-archive-components.md#module-073468d155f8b0f8)

- `CollatzFrontierDelay.state19` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-885fe830d4e8bde7"></a>
## `CollatzFrontierDelay.state2`

Import `CollatzArchive.FrontierDelay.State2` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/State2.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L33-L38)

Imports [`CollatzArchive.FrontierDelay.Ordinary`](collatz-archive-components.md#module-ec89605521cd3c00) · [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.State1`](collatz-archive-components.md#module-56ba755db98dc7f2)

- `CollatzFrontierDelay.state2` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-8a90c7f5d9f1e96d"></a>
## `CollatzFrontierDelay.state3`

Import `CollatzArchive.FrontierDelay.State3` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/State3.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L44-L49)

Imports [`CollatzArchive.FrontierDelay.Ordinary`](collatz-archive-components.md#module-ec89605521cd3c00) · [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.State2`](collatz-archive-components.md#module-885fe830d4e8bde7)

- `CollatzFrontierDelay.state3` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-ec0ac294ecad0153"></a>
## `CollatzFrontierDelay.state4`

Import `CollatzArchive.FrontierDelay.State4` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/State4.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L55-L60)

Imports [`CollatzArchive.FrontierDelay.Ordinary`](collatz-archive-components.md#module-ec89605521cd3c00) · [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.State3`](collatz-archive-components.md#module-8a90c7f5d9f1e96d)

- `CollatzFrontierDelay.state4` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-8e346c06e68d5a8a"></a>
## `CollatzFrontierDelay.state5`

Import `CollatzArchive.FrontierDelay.State5` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/State5.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L66-L71)

Imports [`CollatzArchive.FrontierDelay.Ordinary`](collatz-archive-components.md#module-ec89605521cd3c00) · [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.State4`](collatz-archive-components.md#module-ec0ac294ecad0153)

- `CollatzFrontierDelay.state5` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-6685daef5eaf94ff"></a>
## `CollatzFrontierDelay.state6`

Import `CollatzArchive.FrontierDelay.State6` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/State6.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L77-L82)

Imports [`CollatzArchive.FrontierDelay.Ordinary`](collatz-archive-components.md#module-ec89605521cd3c00) · [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.State5`](collatz-archive-components.md#module-8e346c06e68d5a8a)

- `CollatzFrontierDelay.state6` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-4cea596d49215db8"></a>
## `CollatzFrontierDelay.state7`

Import `CollatzArchive.FrontierDelay.State7` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/State7.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L88-L93)

Imports [`CollatzArchive.FrontierDelay.Ordinary`](collatz-archive-components.md#module-ec89605521cd3c00) · [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.State6`](collatz-archive-components.md#module-6685daef5eaf94ff)

- `CollatzFrontierDelay.state7` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-bebb88239cd66bb1"></a>
## `CollatzFrontierDelay.state8`

Import `CollatzArchive.FrontierDelay.State8` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/State8.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L99-L104)

Imports [`CollatzArchive.FrontierDelay.Ordinary`](collatz-archive-components.md#module-ec89605521cd3c00) · [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.State7`](collatz-archive-components.md#module-4cea596d49215db8)

- `CollatzFrontierDelay.state8` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-f3f74cd1b42e3094"></a>
## `CollatzFrontierDelay.state9`

Import `CollatzArchive.FrontierDelay.State9` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/FrontierDelay/State9.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/CollatzFrontierDelay.lean#L110-L115)

Imports [`CollatzArchive.FrontierDelay.Ordinary`](collatz-archive-components.md#module-ec89605521cd3c00) · [`CollatzArchive.FrontierDelay.Iterate`](collatz-archive-components.md#module-1f4d4124ef4c3d78) · [`CollatzArchive.FrontierDelay.State8`](collatz-archive-components.md#module-bebb88239cd66bb1)

- `CollatzFrontierDelay.state9` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#25](https://github.com/ilakkmanoharan/LemmaPilot/pull/25) (related pr) · [#288015](https://github.com/lefttosolve2/open-math-agents/pull/288015) (source pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (graph related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (related pr)
  - [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-437fee5258e629a1"></a>
## `CollatzFoundations.block_endpoint`

Import `CollatzArchive.HalvingBlocks.BlockEndpoint` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/HalvingBlocks/BlockEndpoint.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean#L140-L148)

Imports [`CollatzArchive.HalvingBlocks.Orbit`](collatz-archive-components.md#module-1de8ed157903302e) · [`CollatzArchive.HalvingBlocks.OrbitAdd`](collatz-archive-components.md#module-f11329c7c19a6043) · [`CollatzArchive.HalvingBlocks.OddRun`](collatz-archive-components.md#module-1adecf208c85c764) · [`CollatzArchive.HalvingBlocks.ShortcutOddRunParities`](collatz-archive-components.md#module-80c8a89d1ebc8890) · [`CollatzArchive.HalvingBlocks.EvenRun`](collatz-archive-components.md#module-0818d45276f7699a)

- `CollatzFoundations.block_endpoint` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [A Research Note on Geometric Descent for Collatz](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note) (related work) · [CCC](https://ccchallenge.org/#Manoharan2026l) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v) | [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w)
  - [#23](https://github.com/ilakkmanoharan/LemmaPilot/pull/23) (related pr) · [#242565](https://github.com/lefttosolve2/open-math-agents/pull/242565) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (source pr)
  - [LP5:D02](../collatz/graph.json)

<a id="module-294d05676155b987"></a>
## `CollatzFoundations.descent_mod_four_one`

Import `CollatzArchive.HalvingBlocks.DescentModFourOne` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/HalvingBlocks/DescentModFourOne.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean#L61-L76)

Imports [`CollatzArchive.HalvingBlocks.Ordinary`](collatz-archive-components.md#module-60da93029e3d87c1) · [`CollatzArchive.HalvingBlocks.Orbit`](collatz-archive-components.md#module-1de8ed157903302e)

- `CollatzFoundations.descent_mod_four_one` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [A Research Note on Geometric Descent for Collatz](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note) (related work) · [CCC](https://ccchallenge.org/#Manoharan2026l) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v) | [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j)
  - [#23](https://github.com/ilakkmanoharan/LemmaPilot/pull/23) (related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (source pr)
  - [LP2:D01](../collatz/graph.json)

<a id="module-0818d45276f7699a"></a>
## `CollatzFoundations.even_run`

Import `CollatzArchive.HalvingBlocks.EvenRun` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/HalvingBlocks/EvenRun.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean#L126-L139)

Imports [`CollatzArchive.HalvingBlocks.Ordinary`](collatz-archive-components.md#module-60da93029e3d87c1) · [`CollatzArchive.HalvingBlocks.Orbit`](collatz-archive-components.md#module-1de8ed157903302e) · [`CollatzArchive.HalvingBlocks.OrbitAdd`](collatz-archive-components.md#module-f11329c7c19a6043)

- `CollatzFoundations.even_run` · proof
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y) | [A Research Note on Geometric Descent for Collatz](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note) (related work) · [CCC](https://ccchallenge.org/#Manoharan2026l) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#23](https://github.com/ilakkmanoharan/LemmaPilot/pull/23) (related pr) · [#242565](https://github.com/lefttosolve2/open-math-agents/pull/242565) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#277414](https://github.com/lefttosolve2/open-math-agents/pull/277414) (graph related pr) · [#278119](https://github.com/lefttosolve2/open-math-agents/pull/278119) (graph related pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (source pr) · [#278106](https://github.com/lefttosolve2/open-math-agents/pull/278106) (graph related pr)
  - [LP5](../collatz/graph.json) · [LP8](../collatz/graph.json) · [LP1](../collatz/graph.json) · [LP13](../collatz/graph.json)

<a id="module-11e944c049921318"></a>
## `CollatzFoundations.eventual_descent_iff`

Import `CollatzArchive.HalvingBlocks.EventualDescentIff` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/HalvingBlocks/EventualDescentIff.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean#L41-L60)

Imports [`CollatzArchive.HalvingBlocks.Ordinary`](collatz-archive-components.md#module-60da93029e3d87c1) · [`CollatzArchive.HalvingBlocks.Orbit`](collatz-archive-components.md#module-1de8ed157903302e) · [`CollatzArchive.HalvingBlocks.OrbitPos`](collatz-archive-components.md#module-ab92c584bd9099ef) · [`CollatzArchive.HalvingBlocks.OrbitAdd`](collatz-archive-components.md#module-f11329c7c19a6043)

- `CollatzFoundations.eventual_descent_iff` · proof
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v) | [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [A Research Note on Geometric Descent for Collatz](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note) (related work) · [CCC](https://ccchallenge.org/#Manoharan2026l)
  - [#23](https://github.com/ilakkmanoharan/LemmaPilot/pull/23) (related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (source pr)
  - [LP1:D01](../collatz/graph.json)

<a id="module-0549b9b0e4790cf3"></a>
## `CollatzFoundations.odd_pair`

Import `CollatzArchive.HalvingBlocks.OddPair` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/HalvingBlocks/OddPair.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean#L77-L82)

Imports [`CollatzArchive.HalvingBlocks.Ordinary`](collatz-archive-components.md#module-60da93029e3d87c1) · [`CollatzArchive.HalvingBlocks.Orbit`](collatz-archive-components.md#module-1de8ed157903302e)

- `CollatzFoundations.odd_pair` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y) | [A Research Note on Geometric Descent for Collatz](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note) (related work) · [CCC](https://ccchallenge.org/#Manoharan2026l) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#23](https://github.com/ilakkmanoharan/LemmaPilot/pull/23) (related pr) · [#242565](https://github.com/lefttosolve2/open-math-agents/pull/242565) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#277414](https://github.com/lefttosolve2/open-math-agents/pull/277414) (graph related pr) · [#278119](https://github.com/lefttosolve2/open-math-agents/pull/278119) (graph related pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (source pr) · [#278106](https://github.com/lefttosolve2/open-math-agents/pull/278106) (graph related pr)
  - [LP5](../collatz/graph.json) · [LP8](../collatz/graph.json) · [LP1](../collatz/graph.json) · [LP13](../collatz/graph.json)

<a id="module-1adecf208c85c764"></a>
## `CollatzFoundations.odd_run`

Import `CollatzArchive.HalvingBlocks.OddRun` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/HalvingBlocks/OddRun.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean#L83-L98)

Imports [`CollatzArchive.HalvingBlocks.Orbit`](collatz-archive-components.md#module-1de8ed157903302e) · [`CollatzArchive.HalvingBlocks.OrbitAdd`](collatz-archive-components.md#module-f11329c7c19a6043) · [`CollatzArchive.HalvingBlocks.OddPair`](collatz-archive-components.md#module-0549b9b0e4790cf3)

- `CollatzFoundations.odd_run` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y) | [A Research Note on Geometric Descent for Collatz](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note) (related work) · [CCC](https://ccchallenge.org/#Manoharan2026l) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#23](https://github.com/ilakkmanoharan/LemmaPilot/pull/23) (related pr) · [#242565](https://github.com/lefttosolve2/open-math-agents/pull/242565) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#277414](https://github.com/lefttosolve2/open-math-agents/pull/277414) (graph related pr) · [#278119](https://github.com/lefttosolve2/open-math-agents/pull/278119) (graph related pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (source pr) · [#278106](https://github.com/lefttosolve2/open-math-agents/pull/278106) (graph related pr)
  - [LP5](../collatz/graph.json) · [LP8](../collatz/graph.json) · [LP1](../collatz/graph.json) · [LP13](../collatz/graph.json)

<a id="module-1de8ed157903302e"></a>
## `CollatzFoundations.orbit`

Import `CollatzArchive.HalvingBlocks.Orbit` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/HalvingBlocks/Orbit.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean#L21-L24)

Imports [`CollatzArchive.HalvingBlocks.Ordinary`](collatz-archive-components.md#module-60da93029e3d87c1)

- `CollatzFoundations.orbit` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y) | [A Research Note on Geometric Descent for Collatz](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note) (related work) · [CCC](https://ccchallenge.org/#Manoharan2026l) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#23](https://github.com/ilakkmanoharan/LemmaPilot/pull/23) (related pr) · [#242565](https://github.com/lefttosolve2/open-math-agents/pull/242565) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#277414](https://github.com/lefttosolve2/open-math-agents/pull/277414) (graph related pr) · [#278119](https://github.com/lefttosolve2/open-math-agents/pull/278119) (graph related pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (source pr) · [#278106](https://github.com/lefttosolve2/open-math-agents/pull/278106) (graph related pr)
  - [LP5](../collatz/graph.json) · [LP8](../collatz/graph.json) · [LP1](../collatz/graph.json) · [LP13](../collatz/graph.json)

<a id="module-f11329c7c19a6043"></a>
## `CollatzFoundations.orbit_add`

Import `CollatzArchive.HalvingBlocks.OrbitAdd` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/HalvingBlocks/OrbitAdd.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean#L33-L40)

Imports [`CollatzArchive.HalvingBlocks.Ordinary`](collatz-archive-components.md#module-60da93029e3d87c1) · [`CollatzArchive.HalvingBlocks.Orbit`](collatz-archive-components.md#module-1de8ed157903302e)

- `CollatzFoundations.orbit_add` · proof
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y) | [A Research Note on Geometric Descent for Collatz](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note) (related work) · [CCC](https://ccchallenge.org/#Manoharan2026l) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#23](https://github.com/ilakkmanoharan/LemmaPilot/pull/23) (related pr) · [#242565](https://github.com/lefttosolve2/open-math-agents/pull/242565) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#277414](https://github.com/lefttosolve2/open-math-agents/pull/277414) (graph related pr) · [#278119](https://github.com/lefttosolve2/open-math-agents/pull/278119) (graph related pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (source pr) · [#278106](https://github.com/lefttosolve2/open-math-agents/pull/278106) (graph related pr)
  - [LP5](../collatz/graph.json) · [LP8](../collatz/graph.json) · [LP1](../collatz/graph.json) · [LP13](../collatz/graph.json)

<a id="module-ab92c584bd9099ef"></a>
## `CollatzFoundations.orbit_pos`

Import `CollatzArchive.HalvingBlocks.OrbitPos` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/HalvingBlocks/OrbitPos.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean#L25-L32)

Imports [`CollatzArchive.HalvingBlocks.Ordinary`](collatz-archive-components.md#module-60da93029e3d87c1) · [`CollatzArchive.HalvingBlocks.Orbit`](collatz-archive-components.md#module-1de8ed157903302e)

- `CollatzFoundations.orbit_pos` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y) | [A Research Note on Geometric Descent for Collatz](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note) (related work) · [CCC](https://ccchallenge.org/#Manoharan2026l) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#23](https://github.com/ilakkmanoharan/LemmaPilot/pull/23) (related pr) · [#242565](https://github.com/lefttosolve2/open-math-agents/pull/242565) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#277414](https://github.com/lefttosolve2/open-math-agents/pull/277414) (graph related pr) · [#278119](https://github.com/lefttosolve2/open-math-agents/pull/278119) (graph related pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (source pr) · [#278106](https://github.com/lefttosolve2/open-math-agents/pull/278106) (graph related pr)
  - [LP5](../collatz/graph.json) · [LP8](../collatz/graph.json) · [LP1](../collatz/graph.json) · [LP13](../collatz/graph.json)

<a id="module-60da93029e3d87c1"></a>
## `CollatzFoundations.ordinary`

Import `CollatzArchive.HalvingBlocks.Ordinary` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/HalvingBlocks/Ordinary.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean#L18-L20)

- `CollatzFoundations.ordinary` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y) | [A Research Note on Geometric Descent for Collatz](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note) (related work) · [CCC](https://ccchallenge.org/#Manoharan2026l) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#23](https://github.com/ilakkmanoharan/LemmaPilot/pull/23) (related pr) · [#242565](https://github.com/lefttosolve2/open-math-agents/pull/242565) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#277414](https://github.com/lefttosolve2/open-math-agents/pull/277414) (graph related pr) · [#278119](https://github.com/lefttosolve2/open-math-agents/pull/278119) (graph related pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (source pr) · [#278106](https://github.com/lefttosolve2/open-math-agents/pull/278106) (graph related pr)
  - [LP5](../collatz/graph.json) · [LP8](../collatz/graph.json) · [LP1](../collatz/graph.json) · [LP13](../collatz/graph.json)

<a id="module-80c8a89d1ebc8890"></a>
## `CollatzFoundations.shortcut_odd_run_parities`

Import `CollatzArchive.HalvingBlocks.ShortcutOddRunParities` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/HalvingBlocks/ShortcutOddRunParities.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/df26e7a60c1291058c6614265e0d2875f155fd88/research/collatz-maximal-halving-blocks/Formal/CollatzHalvingBlocks.lean#L99-L125)

Imports [`CollatzArchive.HalvingBlocks.Orbit`](collatz-archive-components.md#module-1de8ed157903302e) · [`CollatzArchive.HalvingBlocks.OddRun`](collatz-archive-components.md#module-1adecf208c85c764)

- `CollatzFoundations.shortcut_odd_run_parities` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [A Research Note on Geometric Descent for Collatz](https://sci-layer.vercel.app/articles/collatz-geometric-descent-research-note) (related work) · [CCC](https://ccchallenge.org/#Manoharan2026l) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v) | [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w)
  - [#23](https://github.com/ilakkmanoharan/LemmaPilot/pull/23) (related pr) · [#242565](https://github.com/lefttosolve2/open-math-agents/pull/242565) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (source pr)
  - [LP5:D01](../collatz/graph.json)

<a id="module-488c9a7f995e63c0"></a>
## `CollatzOrbitIntersection.affineOrbit`

Import `CollatzArchive.OrbitIntersection.AffineOrbit` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/AffineOrbit.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L177-L185)

Imports [`CollatzArchive.OrbitIntersection.AffineStep`](collatz-archive-components.md#module-25b6776e094d9199)

- `CollatzOrbitIntersection.affineOrbit` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-abd0380419287658"></a>
## `CollatzOrbitIntersection.affineOrbit_apply`

Import `CollatzArchive.OrbitIntersection.AffineOrbitApply` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/AffineOrbitApply.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L186-L204)

Imports [`CollatzArchive.OrbitIntersection.Step`](collatz-archive-components.md#module-9acc21ec142568de) · [`CollatzArchive.OrbitIntersection.Orbit`](collatz-archive-components.md#module-0631088212389ad8) · [`CollatzArchive.OrbitIntersection.AffineStep`](collatz-archive-components.md#module-25b6776e094d9199) · [`CollatzArchive.OrbitIntersection.AffineStepApply`](collatz-archive-components.md#module-9d973b2ca92b17e9) · [`CollatzArchive.OrbitIntersection.AffineOrbit`](collatz-archive-components.md#module-488c9a7f995e63c0)

- `CollatzOrbitIntersection.affineOrbit_apply` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-25b6776e094d9199"></a>
## `CollatzOrbitIntersection.affineStep`

Import `CollatzArchive.OrbitIntersection.AffineStep` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/AffineStep.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L158-L160)

- `CollatzOrbitIntersection.affineStep` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-9d973b2ca92b17e9"></a>
## `CollatzOrbitIntersection.affineStep_apply`

Import `CollatzArchive.OrbitIntersection.AffineStepApply` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/AffineStepApply.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L161-L176)

Imports [`CollatzArchive.OrbitIntersection.Step`](collatz-archive-components.md#module-9acc21ec142568de) · [`CollatzArchive.OrbitIntersection.AffineStep`](collatz-archive-components.md#module-25b6776e094d9199)

- `CollatzOrbitIntersection.affineStep_apply` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-091aefa433570b1c"></a>
## `CollatzOrbitIntersection.all_convergence_of_coprime`

Import `CollatzArchive.OrbitIntersection.AllConvergenceOfCoprime` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/AllConvergenceOfCoprime.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L130-L147)

Imports [`CollatzArchive.OrbitIntersection.Step`](collatz-archive-components.md#module-9acc21ec142568de) · [`CollatzArchive.OrbitIntersection.Orbit`](collatz-archive-components.md#module-0631088212389ad8) · [`CollatzArchive.OrbitIntersection.OrbitAdd`](collatz-archive-components.md#module-f66d379622774305)

- `CollatzOrbitIntersection.all_convergence_of_coprime` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-12f0ed8cff520197"></a>
## `CollatzOrbitIntersection.Certificate`

Import `CollatzArchive.OrbitIntersection.Certificate` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/Certificate.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L205-L210)

- `CollatzOrbitIntersection.Certificate` · structure
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-df79b35dc37bfd52"></a>
## `CollatzOrbitIntersection.convergence_from_survivors`

Import `CollatzArchive.OrbitIntersection.ConvergenceFromSurvivors` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/ConvergenceFromSurvivors.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L699-L710)

Imports [`CollatzArchive.OrbitIntersection.Orbit`](collatz-archive-components.md#module-0631088212389ad8) · [`CollatzArchive.OrbitIntersection.OrdinaryOrbit`](collatz-archive-components.md#module-0d4d8fbc0ca5bb94) · [`CollatzArchive.OrbitIntersection.MeetsSmaller`](collatz-archive-components.md#module-e3ca7eb1beda3786) · [`CollatzArchive.OrbitIntersection.OrdinaryConvergenceOfIntersections`](collatz-archive-components.md#module-0e81de126b4d8415) · [`CollatzArchive.OrbitIntersection.Survivors`](collatz-archive-components.md#module-5cd5362f67f7a347) · [`CollatzArchive.OrbitIntersection.Covered`](collatz-archive-components.md#module-e48d905567a5a1b4) · [`CollatzArchive.OrbitIntersection.OutsideMod36MeetsSmaller`](collatz-archive-components.md#module-35fc6fd6893b3e24)

- `CollatzOrbitIntersection.convergence_from_survivors` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr) · [#244188](https://github.com/lefttosolve2/open-math-agents/pull/244188) (graph related pr) · [#244462](https://github.com/lefttosolve2/open-math-agents/pull/244462) (graph related pr)
  - [LP10:D05](../collatz/graph.json)

<a id="module-e125dd3fb24bc44e"></a>
## `CollatzOrbitIntersection.coprime_convergence_of_intersections`

Import `CollatzArchive.OrbitIntersection.CoprimeConvergenceOfIntersections` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/CoprimeConvergenceOfIntersections.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L92-L129)

Imports [`CollatzArchive.OrbitIntersection.Step`](collatz-archive-components.md#module-9acc21ec142568de) · [`CollatzArchive.OrbitIntersection.Orbit`](collatz-archive-components.md#module-0631088212389ad8) · [`CollatzArchive.OrbitIntersection.OrbitAdd`](collatz-archive-components.md#module-f66d379622774305) · [`CollatzArchive.OrbitIntersection.MeetsSmaller`](collatz-archive-components.md#module-e3ca7eb1beda3786)

- `CollatzOrbitIntersection.coprime_convergence_of_intersections` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-97b3a5774d0ef467"></a>
## `CollatzOrbitIntersection.coverage`

Import `CollatzArchive.OrbitIntersection.Coverage` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/Coverage.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L650-L662)

Imports [`CollatzArchive.OrbitIntersection.CoveredClass`](collatz-archive-components.md#module-56bc3503d1026418) · [`CollatzArchive.OrbitIntersection.CoverageQuotient`](collatz-archive-components.md#module-8bc93daed9e163e2)

- `CollatzOrbitIntersection.coverage` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-8bc93daed9e163e2"></a>
## `CollatzOrbitIntersection.coverageQuotient`

Import `CollatzArchive.OrbitIntersection.CoverageQuotient` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/CoverageQuotient.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L643-L649)

Imports [`CollatzArchive.OrbitIntersection.CoveredClass`](collatz-archive-components.md#module-56bc3503d1026418)

- `CollatzOrbitIntersection.coverageQuotient` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-e48d905567a5a1b4"></a>
## `CollatzOrbitIntersection.covered`

Import `CollatzArchive.OrbitIntersection.Covered` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/Covered.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L663-L670)

Imports [`CollatzArchive.OrbitIntersection.Orbit`](collatz-archive-components.md#module-0631088212389ad8) · [`CollatzArchive.OrbitIntersection.Valid`](collatz-archive-components.md#module-db0c875e05bc70fc) · [`CollatzArchive.OrbitIntersection.ValidSound`](collatz-archive-components.md#module-90aec9d7ae6b1e93) · [`CollatzArchive.OrbitIntersection.Survivors`](collatz-archive-components.md#module-5cd5362f67f7a347) · [`CollatzArchive.OrbitIntersection.DefinitionCertificate`](collatz-archive-components.md#module-67310ad120028399) · [`CollatzArchive.OrbitIntersection.Coverage`](collatz-archive-components.md#module-97b3a5774d0ef467)

- `CollatzOrbitIntersection.covered` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-56bc3503d1026418"></a>
## `CollatzOrbitIntersection.coveredClass`

Import `CollatzArchive.OrbitIntersection.CoveredClass` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/CoveredClass.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L637-L642)

Imports [`CollatzArchive.OrbitIntersection.Valid`](collatz-archive-components.md#module-db0c875e05bc70fc) · [`CollatzArchive.OrbitIntersection.Survivors`](collatz-archive-components.md#module-5cd5362f67f7a347) · [`CollatzArchive.OrbitIntersection.DefinitionCertificate`](collatz-archive-components.md#module-67310ad120028399)

- `CollatzOrbitIntersection.coveredClass` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-67310ad120028399"></a>
## `CollatzOrbitIntersection.certificate`

Import `CollatzArchive.OrbitIntersection.DefinitionCertificate` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/DefinitionCertificate.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L235-L636)

Imports [`CollatzArchive.OrbitIntersection.Certificate`](collatz-archive-components.md#module-12f0ed8cff520197)

- `CollatzOrbitIntersection.certificate` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-afd2cea0fa09d148"></a>
## `CollatzOrbitIntersection.even_affine`

Import `CollatzArchive.OrbitIntersection.EvenAffine` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/EvenAffine.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L17-L21)

Imports [`CollatzArchive.OrbitIntersection.Step`](collatz-archive-components.md#module-9acc21ec142568de)

- `CollatzOrbitIntersection.even_affine` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-e3ca7eb1beda3786"></a>
## `CollatzOrbitIntersection.MeetsSmaller`

Import `CollatzArchive.OrbitIntersection.MeetsSmaller` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/MeetsSmaller.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L89-L91)

Imports [`CollatzArchive.OrbitIntersection.Orbit`](collatz-archive-components.md#module-0631088212389ad8)

- `CollatzOrbitIntersection.MeetsSmaller` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-667e1e63dfc52fa0"></a>
## `CollatzOrbitIntersection.mixed_intersection`

Import `CollatzArchive.OrbitIntersection.MixedIntersection` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/MixedIntersection.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L22-L54)

Imports [`CollatzArchive.OrbitIntersection.Step`](collatz-archive-components.md#module-9acc21ec142568de) · [`CollatzArchive.OrbitIntersection.Orbit`](collatz-archive-components.md#module-0631088212389ad8) · [`CollatzArchive.OrbitIntersection.OddAffine`](collatz-archive-components.md#module-1ca71fcf39476879) · [`CollatzArchive.OrbitIntersection.EvenAffine`](collatz-archive-components.md#module-afd2cea0fa09d148)

- `CollatzOrbitIntersection.mixed_intersection` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-1ca71fcf39476879"></a>
## `CollatzOrbitIntersection.odd_affine`

Import `CollatzArchive.OrbitIntersection.OddAffine` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/OddAffine.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L12-L16)

Imports [`CollatzArchive.OrbitIntersection.Step`](collatz-archive-components.md#module-9acc21ec142568de)

- `CollatzOrbitIntersection.odd_affine` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-0631088212389ad8"></a>
## `CollatzOrbitIntersection.orbit`

Import `CollatzArchive.OrbitIntersection.Orbit` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/Orbit.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L8-L11)

Imports [`CollatzArchive.OrbitIntersection.Step`](collatz-archive-components.md#module-9acc21ec142568de)

- `CollatzOrbitIntersection.orbit` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-f66d379622774305"></a>
## `CollatzOrbitIntersection.orbit_add`

Import `CollatzArchive.OrbitIntersection.OrbitAdd` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/OrbitAdd.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L62-L66)

Imports [`CollatzArchive.OrbitIntersection.Step`](collatz-archive-components.md#module-9acc21ec142568de) · [`CollatzArchive.OrbitIntersection.Orbit`](collatz-archive-components.md#module-0631088212389ad8)

- `CollatzOrbitIntersection.orbit_add` · proof
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-7edff0f5f6d2adc8"></a>
## `CollatzOrbitIntersection.ordinary`

Import `CollatzArchive.OrbitIntersection.Ordinary` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/Ordinary.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L55-L57)

- `CollatzOrbitIntersection.ordinary` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-0e81de126b4d8415"></a>
## `CollatzOrbitIntersection.ordinary_convergence_of_intersections`

Import `CollatzArchive.OrbitIntersection.OrdinaryConvergenceOfIntersections` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/OrdinaryConvergenceOfIntersections.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L148-L157)

Imports [`CollatzArchive.OrbitIntersection.Orbit`](collatz-archive-components.md#module-0631088212389ad8) · [`CollatzArchive.OrbitIntersection.OrdinaryOrbit`](collatz-archive-components.md#module-0d4d8fbc0ca5bb94) · [`CollatzArchive.OrbitIntersection.OrdinarySimulatesOrbit`](collatz-archive-components.md#module-1a434d65bffe8e65) · [`CollatzArchive.OrbitIntersection.MeetsSmaller`](collatz-archive-components.md#module-e3ca7eb1beda3786) · [`CollatzArchive.OrbitIntersection.CoprimeConvergenceOfIntersections`](collatz-archive-components.md#module-e125dd3fb24bc44e) · [`CollatzArchive.OrbitIntersection.AllConvergenceOfCoprime`](collatz-archive-components.md#module-091aefa433570b1c)

- `CollatzOrbitIntersection.ordinary_convergence_of_intersections` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-0d4d8fbc0ca5bb94"></a>
## `CollatzOrbitIntersection.ordinaryOrbit`

Import `CollatzArchive.OrbitIntersection.OrdinaryOrbit` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/OrdinaryOrbit.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L58-L61)

Imports [`CollatzArchive.OrbitIntersection.Ordinary`](collatz-archive-components.md#module-7edff0f5f6d2adc8)

- `CollatzOrbitIntersection.ordinaryOrbit` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-415b6dd1105713b3"></a>
## `CollatzOrbitIntersection.ordinaryOrbit_add`

Import `CollatzArchive.OrbitIntersection.OrdinaryOrbitAdd` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/OrdinaryOrbitAdd.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L67-L72)

Imports [`CollatzArchive.OrbitIntersection.Ordinary`](collatz-archive-components.md#module-7edff0f5f6d2adc8) · [`CollatzArchive.OrbitIntersection.OrdinaryOrbit`](collatz-archive-components.md#module-0d4d8fbc0ca5bb94)

- `CollatzOrbitIntersection.ordinaryOrbit_add` · proof
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-1a434d65bffe8e65"></a>
## `CollatzOrbitIntersection.ordinary_simulates_orbit`

Import `CollatzArchive.OrbitIntersection.OrdinarySimulatesOrbit` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/OrdinarySimulatesOrbit.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L80-L88)

Imports [`CollatzArchive.OrbitIntersection.Step`](collatz-archive-components.md#module-9acc21ec142568de) · [`CollatzArchive.OrbitIntersection.Orbit`](collatz-archive-components.md#module-0631088212389ad8) · [`CollatzArchive.OrbitIntersection.OrdinaryOrbit`](collatz-archive-components.md#module-0d4d8fbc0ca5bb94) · [`CollatzArchive.OrbitIntersection.OrdinaryOrbitAdd`](collatz-archive-components.md#module-415b6dd1105713b3) · [`CollatzArchive.OrbitIntersection.OrdinarySimulatesStep`](collatz-archive-components.md#module-d05cd70c521a9121)

- `CollatzOrbitIntersection.ordinary_simulates_orbit` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-d05cd70c521a9121"></a>
## `CollatzOrbitIntersection.ordinary_simulates_step`

Import `CollatzArchive.OrbitIntersection.OrdinarySimulatesStep` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/OrdinarySimulatesStep.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L73-L79)

Imports [`CollatzArchive.OrbitIntersection.Step`](collatz-archive-components.md#module-9acc21ec142568de) · [`CollatzArchive.OrbitIntersection.Ordinary`](collatz-archive-components.md#module-7edff0f5f6d2adc8) · [`CollatzArchive.OrbitIntersection.OrdinaryOrbit`](collatz-archive-components.md#module-0d4d8fbc0ca5bb94)

- `CollatzOrbitIntersection.ordinary_simulates_step` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-35fc6fd6893b3e24"></a>
## `CollatzOrbitIntersection.outside_mod36_meets_smaller`

Import `CollatzArchive.OrbitIntersection.OutsideMod36MeetsSmaller` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/OutsideMod36MeetsSmaller.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L671-L698)

Imports [`CollatzArchive.OrbitIntersection.Step`](collatz-archive-components.md#module-9acc21ec142568de) · [`CollatzArchive.OrbitIntersection.Orbit`](collatz-archive-components.md#module-0631088212389ad8) · [`CollatzArchive.OrbitIntersection.MeetsSmaller`](collatz-archive-components.md#module-e3ca7eb1beda3786)

- `CollatzOrbitIntersection.outside_mod36_meets_smaller` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-9acc21ec142568de"></a>
## `CollatzOrbitIntersection.step`

Import `CollatzArchive.OrbitIntersection.Step` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/Step.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L5-L7)

- `CollatzOrbitIntersection.step` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-5cd5362f67f7a347"></a>
## `CollatzOrbitIntersection.survivors`

Import `CollatzArchive.OrbitIntersection.Survivors` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/Survivors.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L233-L234)

- `CollatzOrbitIntersection.survivors` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-db0c875e05bc70fc"></a>
## `CollatzOrbitIntersection.valid`

Import `CollatzArchive.OrbitIntersection.Valid` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/Valid.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L211-L219)

Imports [`CollatzArchive.OrbitIntersection.AffineOrbit`](collatz-archive-components.md#module-488c9a7f995e63c0) · [`CollatzArchive.OrbitIntersection.Certificate`](collatz-archive-components.md#module-12f0ed8cff520197)

- `CollatzOrbitIntersection.valid` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-90aec9d7ae6b1e93"></a>
## `CollatzOrbitIntersection.valid_sound`

Import `CollatzArchive.OrbitIntersection.ValidSound` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/OrbitIntersection/ValidSound.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/6090887bb610625a82901e3498ab79ace88a5f53/research/collatz-orbit-intersection/CollatzOrbitIntersection.lean#L220-L232)

Imports [`CollatzArchive.OrbitIntersection.Orbit`](collatz-archive-components.md#module-0631088212389ad8) · [`CollatzArchive.OrbitIntersection.AffineOrbit`](collatz-archive-components.md#module-488c9a7f995e63c0) · [`CollatzArchive.OrbitIntersection.AffineOrbitApply`](collatz-archive-components.md#module-abd0380419287658) · [`CollatzArchive.OrbitIntersection.Certificate`](collatz-archive-components.md#module-12f0ed8cff520197) · [`CollatzArchive.OrbitIntersection.Valid`](collatz-archive-components.md#module-db0c875e05bc70fc)

- `CollatzOrbitIntersection.valid_sound` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#5](https://github.com/ilakkmanoharan/open-math-agents/pull/5) (source pr)

<a id="module-9d3cb9eab2e803e5"></a>
## `RepeatedResidue.block_residues_iff`

Import `CollatzArchive.RepeatedResidue.BlockResiduesIff` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/RepeatedResidue/BlockResiduesIff.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L66-L110)

Imports [`CollatzArchive.RepeatedResidue.Coprime`](collatz-archive-components.md#module-238d5041bcfbaed4) · [`CollatzArchive.RepeatedResidue.CoprimeSymm`](collatz-archive-components.md#module-25e727092c4fa56d) · [`CollatzArchive.RepeatedResidue.CoprimeDvdOfDvdMulLeft`](collatz-archive-components.md#module-5e630699ec3cef57) · [`CollatzArchive.RepeatedResidue.System`](collatz-archive-components.md#module-79ad8613d19792f5) · [`CollatzArchive.RepeatedResidue.SystemState`](collatz-archive-components.md#module-16640831fc1e7e34) · [`CollatzArchive.RepeatedResidue.CoprimePowerLeft`](collatz-archive-components.md#module-bd3abbc93faba8d0)

- `RepeatedResidue.block_residues_iff` · proof
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#29](https://github.com/ilakkmanoharan/LemmaPilot/pull/29) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (related pr) · [#7](https://github.com/ilakkmanoharan/open-math-agents/pull/7) (source pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr)
  - [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-238d5041bcfbaed4"></a>
## `RepeatedResidue.Coprime`

Import `CollatzArchive.RepeatedResidue.Coprime` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/RepeatedResidue/Coprime.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L13-L14)

- `RepeatedResidue.Coprime` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#29](https://github.com/ilakkmanoharan/LemmaPilot/pull/29) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (related pr) · [#7](https://github.com/ilakkmanoharan/open-math-agents/pull/7) (source pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr)
  - [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-5e630699ec3cef57"></a>
## `RepeatedResidue.Coprime.dvd_of_dvd_mul_left`

Import `CollatzArchive.RepeatedResidue.CoprimeDvdOfDvdMulLeft` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/RepeatedResidue/CoprimeDvdOfDvdMulLeft.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L28-L37)

Imports [`CollatzArchive.RepeatedResidue.Coprime`](collatz-archive-components.md#module-238d5041bcfbaed4)

- `RepeatedResidue.Coprime.dvd_of_dvd_mul_left` · proof
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#29](https://github.com/ilakkmanoharan/LemmaPilot/pull/29) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (related pr) · [#7](https://github.com/ilakkmanoharan/open-math-agents/pull/7) (source pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr)
  - [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-0374ffe3559f1e93"></a>
## `RepeatedResidue.Coprime.mul_left`

Import `CollatzArchive.RepeatedResidue.CoprimeMulLeft` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/RepeatedResidue/CoprimeMulLeft.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L19-L27)

Imports [`CollatzArchive.RepeatedResidue.Coprime`](collatz-archive-components.md#module-238d5041bcfbaed4)

- `RepeatedResidue.Coprime.mul_left` · proof
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#29](https://github.com/ilakkmanoharan/LemmaPilot/pull/29) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (related pr) · [#7](https://github.com/ilakkmanoharan/open-math-agents/pull/7) (source pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr)
  - [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-bd3abbc93faba8d0"></a>
## `RepeatedResidue.coprime_power_left`

Import `CollatzArchive.RepeatedResidue.CoprimePowerLeft` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/RepeatedResidue/CoprimePowerLeft.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L60-L65)

Imports [`CollatzArchive.RepeatedResidue.Coprime`](collatz-archive-components.md#module-238d5041bcfbaed4) · [`CollatzArchive.RepeatedResidue.CoprimeMulLeft`](collatz-archive-components.md#module-0374ffe3559f1e93)

- `RepeatedResidue.coprime_power_left` · proof
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#29](https://github.com/ilakkmanoharan/LemmaPilot/pull/29) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (related pr) · [#7](https://github.com/ilakkmanoharan/open-math-agents/pull/7) (source pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr)
  - [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-25e727092c4fa56d"></a>
## `RepeatedResidue.Coprime.symm`

Import `CollatzArchive.RepeatedResidue.CoprimeSymm` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/RepeatedResidue/CoprimeSymm.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L15-L18)

Imports [`CollatzArchive.RepeatedResidue.Coprime`](collatz-archive-components.md#module-238d5041bcfbaed4)

- `RepeatedResidue.Coprime.symm` · proof
  - `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#29](https://github.com/ilakkmanoharan/LemmaPilot/pull/29) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (related pr) · [#7](https://github.com/ilakkmanoharan/open-math-agents/pull/7) (source pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr)
  - [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-843b2c1b411f3b5d"></a>
## `RepeatedResidue.prefix_affine`

Import `CollatzArchive.RepeatedResidue.PrefixAffine` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/RepeatedResidue/PrefixAffine.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L111-L127)

Imports [`CollatzArchive.RepeatedResidue.System`](collatz-archive-components.md#module-79ad8613d19792f5) · [`CollatzArchive.RepeatedResidue.SystemState`](collatz-archive-components.md#module-16640831fc1e7e34) · [`CollatzArchive.RepeatedResidue.SystemPrefixMultiplier`](collatz-archive-components.md#module-89fff7c5a7e3a1a5) · [`CollatzArchive.RepeatedResidue.SystemPrefixOffset`](collatz-archive-components.md#module-01cfac38af790187)

- `RepeatedResidue.prefix_affine` · proof
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#29](https://github.com/ilakkmanoharan/LemmaPilot/pull/29) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (related pr) · [#7](https://github.com/ilakkmanoharan/open-math-agents/pull/7) (source pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr)
  - [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-5629b056f0db4d65"></a>
## `RepeatedResidue.prefix_multiplier_coprime`

Import `CollatzArchive.RepeatedResidue.PrefixMultiplierCoprime` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/RepeatedResidue/PrefixMultiplierCoprime.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L128-L133)

Imports [`CollatzArchive.RepeatedResidue.Coprime`](collatz-archive-components.md#module-238d5041bcfbaed4) · [`CollatzArchive.RepeatedResidue.CoprimeMulLeft`](collatz-archive-components.md#module-0374ffe3559f1e93) · [`CollatzArchive.RepeatedResidue.System`](collatz-archive-components.md#module-79ad8613d19792f5) · [`CollatzArchive.RepeatedResidue.SystemState`](collatz-archive-components.md#module-16640831fc1e7e34) · [`CollatzArchive.RepeatedResidue.SystemPrefixMultiplier`](collatz-archive-components.md#module-89fff7c5a7e3a1a5)

- `RepeatedResidue.prefix_multiplier_coprime` · proof
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#29](https://github.com/ilakkmanoharan/LemmaPilot/pull/29) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (related pr) · [#7](https://github.com/ilakkmanoharan/open-math-agents/pull/7) (source pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr)
  - [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-96fe717281cb0445"></a>
## `RepeatedResidue.repeated_factor_iff`

Import `CollatzArchive.RepeatedResidue.RepeatedFactorIff` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/RepeatedResidue/RepeatedFactorIff.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L184-L191)

Imports [`CollatzArchive.RepeatedResidue.CoprimeSymm`](collatz-archive-components.md#module-25e727092c4fa56d) · [`CollatzArchive.RepeatedResidue.System`](collatz-archive-components.md#module-79ad8613d19792f5) · [`CollatzArchive.RepeatedResidue.SystemState`](collatz-archive-components.md#module-16640831fc1e7e34) · [`CollatzArchive.RepeatedResidue.BlockResiduesIff`](collatz-archive-components.md#module-9d3cb9eab2e803e5) · [`CollatzArchive.RepeatedResidue.SystemScaledGap`](collatz-archive-components.md#module-a251b0e73b2cc230) · [`CollatzArchive.RepeatedResidue.RepeatedResidueClass`](collatz-archive-components.md#module-d28bf36a1c739e77)

- `RepeatedResidue.repeated_factor_iff` · proof
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#29](https://github.com/ilakkmanoharan/LemmaPilot/pull/29) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (related pr) · [#7](https://github.com/ilakkmanoharan/open-math-agents/pull/7) (source pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr)
  - [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-d28bf36a1c739e77"></a>
## `RepeatedResidue.repeated_residue_class`

Import `CollatzArchive.RepeatedResidue.RepeatedResidueClass` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/RepeatedResidue/RepeatedResidueClass.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L138-L183)

Imports [`CollatzArchive.RepeatedResidue.Coprime`](collatz-archive-components.md#module-238d5041bcfbaed4) · [`CollatzArchive.RepeatedResidue.CoprimeSymm`](collatz-archive-components.md#module-25e727092c4fa56d) · [`CollatzArchive.RepeatedResidue.CoprimeDvdOfDvdMulLeft`](collatz-archive-components.md#module-5e630699ec3cef57) · [`CollatzArchive.RepeatedResidue.System`](collatz-archive-components.md#module-79ad8613d19792f5) · [`CollatzArchive.RepeatedResidue.SystemState`](collatz-archive-components.md#module-16640831fc1e7e34) · [`CollatzArchive.RepeatedResidue.SystemPrefixMultiplier`](collatz-archive-components.md#module-89fff7c5a7e3a1a5) · [`CollatzArchive.RepeatedResidue.SystemPrefixOffset`](collatz-archive-components.md#module-01cfac38af790187) · [`CollatzArchive.RepeatedResidue.CoprimePowerLeft`](collatz-archive-components.md#module-bd3abbc93faba8d0) · [`CollatzArchive.RepeatedResidue.BlockResiduesIff`](collatz-archive-components.md#module-9d3cb9eab2e803e5) · [`CollatzArchive.RepeatedResidue.PrefixAffine`](collatz-archive-components.md#module-843b2c1b411f3b5d) · [`CollatzArchive.RepeatedResidue.PrefixMultiplierCoprime`](collatz-archive-components.md#module-5629b056f0db4d65) · [`CollatzArchive.RepeatedResidue.SystemScaledGap`](collatz-archive-components.md#module-a251b0e73b2cc230)

- `RepeatedResidue.repeated_residue_class` · proof
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#29](https://github.com/ilakkmanoharan/LemmaPilot/pull/29) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (related pr) · [#7](https://github.com/ilakkmanoharan/open-math-agents/pull/7) (source pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr)
  - [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-79ad8613d19792f5"></a>
## `RepeatedResidue.System`

Import `CollatzArchive.RepeatedResidue.System` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/RepeatedResidue/System.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L38-L46)

Imports [`CollatzArchive.RepeatedResidue.Coprime`](collatz-archive-components.md#module-238d5041bcfbaed4)

- `RepeatedResidue.System` · structure
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#29](https://github.com/ilakkmanoharan/LemmaPilot/pull/29) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (related pr) · [#7](https://github.com/ilakkmanoharan/open-math-agents/pull/7) (source pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr)
  - [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-89fff7c5a7e3a1a5"></a>
## `RepeatedResidue.System.prefixMultiplier`

Import `CollatzArchive.RepeatedResidue.SystemPrefixMultiplier` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/RepeatedResidue/SystemPrefixMultiplier.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L51-L54)

Imports [`CollatzArchive.RepeatedResidue.System`](collatz-archive-components.md#module-79ad8613d19792f5) · [`CollatzArchive.RepeatedResidue.SystemState`](collatz-archive-components.md#module-16640831fc1e7e34)

- `RepeatedResidue.System.prefixMultiplier` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#29](https://github.com/ilakkmanoharan/LemmaPilot/pull/29) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (related pr) · [#7](https://github.com/ilakkmanoharan/open-math-agents/pull/7) (source pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr)
  - [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-01cfac38af790187"></a>
## `RepeatedResidue.System.prefixOffset`

Import `CollatzArchive.RepeatedResidue.SystemPrefixOffset` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/RepeatedResidue/SystemPrefixOffset.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L55-L59)

Imports [`CollatzArchive.RepeatedResidue.System`](collatz-archive-components.md#module-79ad8613d19792f5) · [`CollatzArchive.RepeatedResidue.SystemState`](collatz-archive-components.md#module-16640831fc1e7e34)

- `RepeatedResidue.System.prefixOffset` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#29](https://github.com/ilakkmanoharan/LemmaPilot/pull/29) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (related pr) · [#7](https://github.com/ilakkmanoharan/open-math-agents/pull/7) (source pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr)
  - [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-a251b0e73b2cc230"></a>
## `RepeatedResidue.System.scaledGap`

Import `CollatzArchive.RepeatedResidue.SystemScaledGap` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/RepeatedResidue/SystemScaledGap.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L134-L137)

Imports [`CollatzArchive.RepeatedResidue.System`](collatz-archive-components.md#module-79ad8613d19792f5) · [`CollatzArchive.RepeatedResidue.SystemPrefixMultiplier`](collatz-archive-components.md#module-89fff7c5a7e3a1a5) · [`CollatzArchive.RepeatedResidue.SystemPrefixOffset`](collatz-archive-components.md#module-01cfac38af790187)

- `RepeatedResidue.System.scaledGap` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#29](https://github.com/ilakkmanoharan/LemmaPilot/pull/29) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (related pr) · [#7](https://github.com/ilakkmanoharan/open-math-agents/pull/7) (source pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr)
  - [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-16640831fc1e7e34"></a>
## `RepeatedResidue.System.state`

Import `CollatzArchive.RepeatedResidue.SystemState` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/RepeatedResidue/SystemState.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/a47cece6a9dbeb56246a1bb09023f5aa5865212c/research/residue-affine-repeated-factors/Formal/RepeatedResidue.lean#L47-L50)

Imports [`CollatzArchive.RepeatedResidue.System`](collatz-archive-components.md#module-79ad8613d19792f5)

- `RepeatedResidue.System.state` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Analytic Collatz Reductions and Finite Descent Certificates](https://sci-layer.vercel.app/articles/analytic-collatz-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25169667) · [CCC](https://ccchallenge.org/#Manoharan2026aa) | [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25213277) · [alphaXiv](https://www.alphaxiv.org/abs/2612.adic-geometry-collatz-survivor-trees) | [Finite Parity Words and Exact Descent Tests for Shortcut Collatz](https://sci-layer.vercel.app/articles/finite-parity-words-collatz-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25266004) · [Zenodo](https://zenodo.org/records/25266004) · [alphaXiv](https://www.alphaxiv.org/abs/2612.finite-parity-words-collatz-descent) · [CCC](https://ccchallenge.org/#Manoharan2026-12-15) | [Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures](https://sci-layer.vercel.app/articles/fifty-nine-fractal-cycle-entry-conjectures) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134345) · [alphaXiv](https://www.alphaxiv.org/abs/2612.fifty-nine-fractal-cycle-entry-conjectures) · [CCC](https://ccchallenge.org/#Manoharan2026u) | [Exact reductions for ordinary Collatz orbits using descent, harmonic bounds, and parity counts](https://sci-layer.vercel.app/articles/ordinary-collatz-exact-reductions) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25206066) · [CCC](https://ccchallenge.org/#Manoharan2026-12-14) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y)
  - [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#29](https://github.com/ilakkmanoharan/LemmaPilot/pull/29) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (related pr) · [#7](https://github.com/ilakkmanoharan/open-math-agents/pull/7) (source pr) · [#291754](https://github.com/lefttosolve2/open-math-agents/pull/291754) (graph related pr)
  - [R1.H1.R1.H1.R2.H2.R2](../collatz/graph.json) · [LP14](../collatz/graph.json)

<a id="module-1098efe65069764d"></a>
## `ResidueDescent.allOdd`

Import `CollatzArchive.ResiduePlateaus.AllOdd` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/ResiduePlateaus/AllOdd.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L27-L46)

Imports [`CollatzArchive.ResiduePlateaus.Shortcut`](collatz-archive-components.md#module-f454af53e38d4292) · [`CollatzArchive.ResiduePlateaus.Multiplier`](collatz-archive-components.md#module-db1efbb6171a8ed8) · [`CollatzArchive.ResiduePlateaus.Value`](collatz-archive-components.md#module-53d99091bd2f0bb8) · [`CollatzArchive.ResiduePlateaus.Coefficient`](collatz-archive-components.md#module-6c1bf5d20dfcc088)

- `ResidueDescent.allOdd` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#12](https://github.com/ilakkmanoharan/open-math-agents/pull/12) (source pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (graph related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (graph related pr) · [#244188](https://github.com/lefttosolve2/open-math-agents/pull/244188) (graph related pr) · [#244462](https://github.com/lefttosolve2/open-math-agents/pull/244462) (graph related pr)
  - [LP2](../collatz/graph.json) · [LP6](../collatz/graph.json) · [LP10](../collatz/graph.json)

<a id="module-0bb0fc2aa307b78d"></a>
## `ResidueDescent.allOddNoDescent`

Import `CollatzArchive.ResiduePlateaus.AllOddNoDescent` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/ResiduePlateaus/AllOddNoDescent.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L67-L73)

Imports [`CollatzArchive.ResiduePlateaus.Value`](collatz-archive-components.md#module-53d99091bd2f0bb8) · [`CollatzArchive.ResiduePlateaus.Coefficient`](collatz-archive-components.md#module-6c1bf5d20dfcc088) · [`CollatzArchive.ResiduePlateaus.AllOdd`](collatz-archive-components.md#module-1098efe65069764d)

- `ResidueDescent.allOddNoDescent` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#12](https://github.com/ilakkmanoharan/open-math-agents/pull/12) (source pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (graph related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (graph related pr) · [#244188](https://github.com/lefttosolve2/open-math-agents/pull/244188) (graph related pr) · [#244462](https://github.com/lefttosolve2/open-math-agents/pull/244462) (graph related pr)
  - [LP2](../collatz/graph.json) · [LP6](../collatz/graph.json) · [LP10](../collatz/graph.json)

<a id="module-6c1bf5d20dfcc088"></a>
## `ResidueDescent.coefficient`

Import `CollatzArchive.ResiduePlateaus.Coefficient` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/ResiduePlateaus/Coefficient.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L23-L26)

Imports [`CollatzArchive.ResiduePlateaus.Multiplier`](collatz-archive-components.md#module-db1efbb6171a8ed8) · [`CollatzArchive.ResiduePlateaus.Value`](collatz-archive-components.md#module-53d99091bd2f0bb8)

- `ResidueDescent.coefficient` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#12](https://github.com/ilakkmanoharan/open-math-agents/pull/12) (source pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (graph related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (graph related pr) · [#244188](https://github.com/lefttosolve2/open-math-agents/pull/244188) (graph related pr) · [#244462](https://github.com/lefttosolve2/open-math-agents/pull/244462) (graph related pr)
  - [LP2](../collatz/graph.json) · [LP6](../collatz/graph.json) · [LP10](../collatz/graph.json)

<a id="module-ec53ce7b42bc1732"></a>
## `ResidueDescent.evenDepthPowerGap`

Import `CollatzArchive.ResiduePlateaus.EvenDepthPowerGap` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/ResiduePlateaus/EvenDepthPowerGap.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L74-L88)

- `ResidueDescent.evenDepthPowerGap` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#12](https://github.com/ilakkmanoharan/open-math-agents/pull/12) (source pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (graph related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (graph related pr) · [#244188](https://github.com/lefttosolve2/open-math-agents/pull/244188) (graph related pr) · [#244462](https://github.com/lefttosolve2/open-math-agents/pull/244462) (graph related pr)
  - [LP2](../collatz/graph.json) · [LP6](../collatz/graph.json) · [LP10](../collatz/graph.json)

<a id="module-153d3535638dd376"></a>
## `ResidueDescent.lowerAfterSteps`

Import `CollatzArchive.ResiduePlateaus.LowerAfterSteps` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/ResiduePlateaus/LowerAfterSteps.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L55-L66)

Imports [`CollatzArchive.ResiduePlateaus.Shortcut`](collatz-archive-components.md#module-f454af53e38d4292) · [`CollatzArchive.ResiduePlateaus.Value`](collatz-archive-components.md#module-53d99091bd2f0bb8)

- `ResidueDescent.lowerAfterSteps` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#12](https://github.com/ilakkmanoharan/open-math-agents/pull/12) (source pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (graph related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (graph related pr) · [#244188](https://github.com/lefttosolve2/open-math-agents/pull/244188) (graph related pr) · [#244462](https://github.com/lefttosolve2/open-math-agents/pull/244462) (graph related pr)
  - [LP2](../collatz/graph.json) · [LP6](../collatz/graph.json) · [LP10](../collatz/graph.json)

<a id="module-db1efbb6171a8ed8"></a>
## `ResidueDescent.multiplier`

Import `CollatzArchive.ResiduePlateaus.Multiplier` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/ResiduePlateaus/Multiplier.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L17-L18)

- `ResidueDescent.multiplier` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#12](https://github.com/ilakkmanoharan/open-math-agents/pull/12) (source pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (graph related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (graph related pr) · [#244188](https://github.com/lefttosolve2/open-math-agents/pull/244188) (graph related pr) · [#244462](https://github.com/lefttosolve2/open-math-agents/pull/244462) (graph related pr)
  - [LP2](../collatz/graph.json) · [LP6](../collatz/graph.json) · [LP10](../collatz/graph.json)

<a id="module-1133ca146ec890cb"></a>
## `ResidueDescent.plateauNoDescent`

Import `CollatzArchive.ResiduePlateaus.PlateauNoDescent` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/ResiduePlateaus/PlateauNoDescent.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L89-L105)

Imports [`CollatzArchive.ResiduePlateaus.Value`](collatz-archive-components.md#module-53d99091bd2f0bb8) · [`CollatzArchive.ResiduePlateaus.Coefficient`](collatz-archive-components.md#module-6c1bf5d20dfcc088) · [`CollatzArchive.ResiduePlateaus.AllOdd`](collatz-archive-components.md#module-1098efe65069764d) · [`CollatzArchive.ResiduePlateaus.ValueAdd`](collatz-archive-components.md#module-56850e795466aa62) · [`CollatzArchive.ResiduePlateaus.LowerAfterSteps`](collatz-archive-components.md#module-153d3535638dd376) · [`CollatzArchive.ResiduePlateaus.AllOddNoDescent`](collatz-archive-components.md#module-0bb0fc2aa307b78d) · [`CollatzArchive.ResiduePlateaus.EvenDepthPowerGap`](collatz-archive-components.md#module-ec53ce7b42bc1732)

- `ResidueDescent.plateauNoDescent` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#12](https://github.com/ilakkmanoharan/open-math-agents/pull/12) (source pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (graph related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (graph related pr) · [#244188](https://github.com/lefttosolve2/open-math-agents/pull/244188) (graph related pr) · [#244462](https://github.com/lefttosolve2/open-math-agents/pull/244462) (graph related pr)
  - [LP2](../collatz/graph.json) · [LP6](../collatz/graph.json) · [LP10](../collatz/graph.json)

<a id="module-621cf48ce425006d"></a>
## `ResidueDescent.plateauRepresentative`

Import `CollatzArchive.ResiduePlateaus.PlateauRepresentative` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/ResiduePlateaus/PlateauRepresentative.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L106-L112)

- `ResidueDescent.plateauRepresentative` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#12](https://github.com/ilakkmanoharan/open-math-agents/pull/12) (source pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (graph related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (graph related pr) · [#244188](https://github.com/lefttosolve2/open-math-agents/pull/244188) (graph related pr) · [#244462](https://github.com/lefttosolve2/open-math-agents/pull/244462) (graph related pr)
  - [LP2](../collatz/graph.json) · [LP6](../collatz/graph.json) · [LP10](../collatz/graph.json)

<a id="module-9432c2856289503f"></a>
## `ResidueDescent.plateauSurvives`

Import `CollatzArchive.ResiduePlateaus.PlateauSurvives` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/ResiduePlateaus/PlateauSurvives.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L113-L120)

Imports [`CollatzArchive.ResiduePlateaus.Value`](collatz-archive-components.md#module-53d99091bd2f0bb8) · [`CollatzArchive.ResiduePlateaus.PlateauNoDescent`](collatz-archive-components.md#module-1133ca146ec890cb) · [`CollatzArchive.ResiduePlateaus.PlateauRepresentative`](collatz-archive-components.md#module-621cf48ce425006d)

- `ResidueDescent.plateauSurvives` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#12](https://github.com/ilakkmanoharan/open-math-agents/pull/12) (source pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (graph related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (graph related pr) · [#244188](https://github.com/lefttosolve2/open-math-agents/pull/244188) (graph related pr) · [#244462](https://github.com/lefttosolve2/open-math-agents/pull/244462) (graph related pr)
  - [LP2](../collatz/graph.json) · [LP6](../collatz/graph.json) · [LP10](../collatz/graph.json)

<a id="module-f454af53e38d4292"></a>
## `ResidueDescent.shortcut`

Import `CollatzArchive.ResiduePlateaus.Shortcut` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/ResiduePlateaus/Shortcut.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L16)

- `ResidueDescent.shortcut` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#12](https://github.com/ilakkmanoharan/open-math-agents/pull/12) (source pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (graph related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (graph related pr) · [#244188](https://github.com/lefttosolve2/open-math-agents/pull/244188) (graph related pr) · [#244462](https://github.com/lefttosolve2/open-math-agents/pull/244462) (graph related pr)
  - [LP2](../collatz/graph.json) · [LP6](../collatz/graph.json) · [LP10](../collatz/graph.json)

<a id="module-53d99091bd2f0bb8"></a>
## `ResidueDescent.value`

Import `CollatzArchive.ResiduePlateaus.Value` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/ResiduePlateaus/Value.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L19-L22)

Imports [`CollatzArchive.ResiduePlateaus.Shortcut`](collatz-archive-components.md#module-f454af53e38d4292)

- `ResidueDescent.value` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#12](https://github.com/ilakkmanoharan/open-math-agents/pull/12) (source pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (graph related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (graph related pr) · [#244188](https://github.com/lefttosolve2/open-math-agents/pull/244188) (graph related pr) · [#244462](https://github.com/lefttosolve2/open-math-agents/pull/244462) (graph related pr)
  - [LP2](../collatz/graph.json) · [LP6](../collatz/graph.json) · [LP10](../collatz/graph.json)

<a id="module-56850e795466aa62"></a>
## `ResidueDescent.value_add`

Import `CollatzArchive.ResiduePlateaus.ValueAdd` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/ResiduePlateaus/ValueAdd.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/ce41a6b448098b12c9b78aa57112ae7b7c67f5a5/research/collatz-residue-plateaus/Plateau.lean#L47-L54)

Imports [`CollatzArchive.ResiduePlateaus.Shortcut`](collatz-archive-components.md#module-f454af53e38d4292) · [`CollatzArchive.ResiduePlateaus.Value`](collatz-archive-components.md#module-53d99091bd2f0bb8)

- `ResidueDescent.value_add` · proof
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Arithmetic Progression Rigidity for Four Expanding Collatz Blocks](https://sci-layer.vercel.app/articles/collatz-four-block-progression-rigidity) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139713) | [From Collatz Parity Fractals to a Lean-Verified 15-Block Minimum](https://sci-layer.vercel.app/articles/collatz-parity-fractals-lean-15-block-minimum) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134404) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-lean-verified-block-minimum) · [CCC](https://ccchallenge.org/#Manoharan2026e) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#12](https://github.com/ilakkmanoharan/open-math-agents/pull/12) (source pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (graph related pr) · [#278103](https://github.com/lefttosolve2/open-math-agents/pull/278103) (related pr) · [#277424](https://github.com/lefttosolve2/open-math-agents/pull/277424) (graph related pr) · [#244188](https://github.com/lefttosolve2/open-math-agents/pull/244188) (graph related pr) · [#244462](https://github.com/lefttosolve2/open-math-agents/pull/244462) (graph related pr)
  - [LP2](../collatz/graph.json) · [LP6](../collatz/graph.json) · [LP10](../collatz/graph.json)

<a id="module-abd464a9e139e4cb"></a>
## `CollatzTailDensity.count_add`

Import `CollatzArchive.TailDensity.CountAdd` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TailDensity/CountAdd.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzTailDensity.lean#L27-L35)

Imports [`CollatzArchive.TailDensity.Ordinary`](collatz-archive-components.md#module-f5ace855fc11991b) · [`CollatzArchive.TailDensity.EvenCount`](collatz-archive-components.md#module-9962c6332b50d026)

- `CollatzTailDensity.count_add` · proof
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Exact Seed Residues from Repeated Collatz Parity Factors](https://sci-layer.vercel.app/articles/collatz-repeat-parity) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-repeat-parity) · [CCC](https://ccchallenge.org/#Manoharan2026q) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [Recovering Collatz Prefix Residues from Repeated Parity Factors](https://sci-layer.vercel.app/articles/collatz-parity-factor-residues) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-factor-residues) · [CCC](https://ccchallenge.org/#Manoharan2026p) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#12](https://github.com/ilakkmanoharan/LemmaPilot/pull/12) (related pr) · [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (source pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (graph related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (graph related pr)
  - [LP7](../collatz/graph.json) · [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-3470539071e60377"></a>
## `CollatzTailDensity.count_one`

Import `CollatzArchive.TailDensity.CountOne` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TailDensity/CountOne.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzTailDensity.lean#L36-L39)

Imports [`CollatzArchive.TailDensity.Ordinary`](collatz-archive-components.md#module-f5ace855fc11991b) · [`CollatzArchive.TailDensity.EvenCount`](collatz-archive-components.md#module-9962c6332b50d026)

- `CollatzTailDensity.count_one` · proof
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Exact Seed Residues from Repeated Collatz Parity Factors](https://sci-layer.vercel.app/articles/collatz-repeat-parity) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-repeat-parity) · [CCC](https://ccchallenge.org/#Manoharan2026q) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [Recovering Collatz Prefix Residues from Repeated Parity Factors](https://sci-layer.vercel.app/articles/collatz-parity-factor-residues) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-factor-residues) · [CCC](https://ccchallenge.org/#Manoharan2026p) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#12](https://github.com/ilakkmanoharan/LemmaPilot/pull/12) (related pr) · [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (source pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (graph related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (graph related pr)
  - [LP7](../collatz/graph.json) · [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-2bf4f0f9b69ab1fd"></a>
## `CollatzTailDensity.DensitySlack`

Import `CollatzArchive.TailDensity.DensitySlack` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TailDensity/DensitySlack.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzTailDensity.lean#L21-L26)

Imports [`CollatzArchive.TailDensity.OddCount`](collatz-archive-components.md#module-2071824820537541)

- `CollatzTailDensity.DensitySlack` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Exact Seed Residues from Repeated Collatz Parity Factors](https://sci-layer.vercel.app/articles/collatz-repeat-parity) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-repeat-parity) · [CCC](https://ccchallenge.org/#Manoharan2026q) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [Recovering Collatz Prefix Residues from Repeated Parity Factors](https://sci-layer.vercel.app/articles/collatz-parity-factor-residues) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-factor-residues) · [CCC](https://ccchallenge.org/#Manoharan2026p) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#12](https://github.com/ilakkmanoharan/LemmaPilot/pull/12) (related pr) · [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (source pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (graph related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (graph related pr)
  - [LP7](../collatz/graph.json) · [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-3ff9bce27a0160d7"></a>
## `CollatzTailDensity.densitySlack_pays`

Import `CollatzArchive.TailDensity.DensitySlackPays` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TailDensity/DensitySlackPays.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzTailDensity.lean#L82-L94)

Imports [`CollatzArchive.TailDensity.Ordinary`](collatz-archive-components.md#module-f5ace855fc11991b) · [`CollatzArchive.TailDensity.Shortcut`](collatz-archive-components.md#module-3bc12f12eedd175a) · [`CollatzArchive.TailDensity.OddCount`](collatz-archive-components.md#module-2071824820537541) · [`CollatzArchive.TailDensity.EvenCount`](collatz-archive-components.md#module-9962c6332b50d026) · [`CollatzArchive.TailDensity.DensitySlack`](collatz-archive-components.md#module-2bf4f0f9b69ab1fd) · [`CollatzArchive.TailDensity.ShortcutPrefix`](collatz-archive-components.md#module-b9f706df9545a90e)

- `CollatzTailDensity.densitySlack_pays` · proof
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Recovering Collatz Prefix Residues from Repeated Parity Factors](https://sci-layer.vercel.app/articles/collatz-parity-factor-residues) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-factor-residues) · [CCC](https://ccchallenge.org/#Manoharan2026p) | [Exact Seed Residues from Repeated Collatz Parity Factors](https://sci-layer.vercel.app/articles/collatz-repeat-parity) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-repeat-parity) · [CCC](https://ccchallenge.org/#Manoharan2026q) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work)
  - [#12](https://github.com/ilakkmanoharan/LemmaPilot/pull/12) (related pr) · [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (source pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr)
  - [LP11:D02](../collatz/graph.json)

<a id="module-9962c6332b50d026"></a>
## `CollatzTailDensity.evenCount`

Import `CollatzArchive.TailDensity.EvenCount` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TailDensity/EvenCount.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzTailDensity.lean#L18-L20)

Imports [`CollatzArchive.TailDensity.Ordinary`](collatz-archive-components.md#module-f5ace855fc11991b)

- `CollatzTailDensity.evenCount` · def
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Exact Seed Residues from Repeated Collatz Parity Factors](https://sci-layer.vercel.app/articles/collatz-repeat-parity) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-repeat-parity) · [CCC](https://ccchallenge.org/#Manoharan2026q) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [Recovering Collatz Prefix Residues from Repeated Parity Factors](https://sci-layer.vercel.app/articles/collatz-parity-factor-residues) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-factor-residues) · [CCC](https://ccchallenge.org/#Manoharan2026p) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#12](https://github.com/ilakkmanoharan/LemmaPilot/pull/12) (related pr) · [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (source pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (graph related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (graph related pr)
  - [LP7](../collatz/graph.json) · [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-ae8e00dc8965cab8"></a>
## `CollatzTailDensity.even_step`

Import `CollatzArchive.TailDensity.EvenStep` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TailDensity/EvenStep.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzTailDensity.lean#L40-L42)

Imports [`CollatzArchive.TailDensity.Ordinary`](collatz-archive-components.md#module-f5ace855fc11991b)

- `CollatzTailDensity.even_step` · proof
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Exact Seed Residues from Repeated Collatz Parity Factors](https://sci-layer.vercel.app/articles/collatz-repeat-parity) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-repeat-parity) · [CCC](https://ccchallenge.org/#Manoharan2026q) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [Recovering Collatz Prefix Residues from Repeated Parity Factors](https://sci-layer.vercel.app/articles/collatz-parity-factor-residues) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-factor-residues) · [CCC](https://ccchallenge.org/#Manoharan2026p) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#12](https://github.com/ilakkmanoharan/LemmaPilot/pull/12) (related pr) · [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (source pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (graph related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (graph related pr)
  - [LP7](../collatz/graph.json) · [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-2071824820537541"></a>
## `CollatzTailDensity.oddCount`

Import `CollatzArchive.TailDensity.OddCount` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TailDensity/OddCount.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzTailDensity.lean#L14-L17)

Imports [`CollatzArchive.TailDensity.Shortcut`](collatz-archive-components.md#module-3bc12f12eedd175a)

- `CollatzTailDensity.oddCount` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Exact Seed Residues from Repeated Collatz Parity Factors](https://sci-layer.vercel.app/articles/collatz-repeat-parity) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-repeat-parity) · [CCC](https://ccchallenge.org/#Manoharan2026q) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [Recovering Collatz Prefix Residues from Repeated Parity Factors](https://sci-layer.vercel.app/articles/collatz-parity-factor-residues) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-factor-residues) · [CCC](https://ccchallenge.org/#Manoharan2026p) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#12](https://github.com/ilakkmanoharan/LemmaPilot/pull/12) (related pr) · [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (source pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (graph related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (graph related pr)
  - [LP7](../collatz/graph.json) · [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-a81df4c7e75d1b7f"></a>
## `CollatzTailDensity.odd_step`

Import `CollatzArchive.TailDensity.OddStep` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TailDensity/OddStep.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzTailDensity.lean#L43-L45)

Imports [`CollatzArchive.TailDensity.Ordinary`](collatz-archive-components.md#module-f5ace855fc11991b)

- `CollatzTailDensity.odd_step` · proof
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Exact Seed Residues from Repeated Collatz Parity Factors](https://sci-layer.vercel.app/articles/collatz-repeat-parity) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-repeat-parity) · [CCC](https://ccchallenge.org/#Manoharan2026q) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [Recovering Collatz Prefix Residues from Repeated Parity Factors](https://sci-layer.vercel.app/articles/collatz-parity-factor-residues) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-factor-residues) · [CCC](https://ccchallenge.org/#Manoharan2026p) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#12](https://github.com/ilakkmanoharan/LemmaPilot/pull/12) (related pr) · [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (source pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (graph related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (graph related pr)
  - [LP7](../collatz/graph.json) · [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-f5ace855fc11991b"></a>
## `CollatzTailDensity.ordinary`

Import `CollatzArchive.TailDensity.Ordinary` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TailDensity/Ordinary.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzTailDensity.lean#L10-L11)

- `CollatzTailDensity.ordinary` · def
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Exact Seed Residues from Repeated Collatz Parity Factors](https://sci-layer.vercel.app/articles/collatz-repeat-parity) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-repeat-parity) · [CCC](https://ccchallenge.org/#Manoharan2026q) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [Recovering Collatz Prefix Residues from Repeated Parity Factors](https://sci-layer.vercel.app/articles/collatz-parity-factor-residues) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-factor-residues) · [CCC](https://ccchallenge.org/#Manoharan2026p) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#12](https://github.com/ilakkmanoharan/LemmaPilot/pull/12) (related pr) · [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (source pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (graph related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (graph related pr)
  - [LP7](../collatz/graph.json) · [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-4e11b0acdf985ba9"></a>
## `CollatzTailDensity.residue27_residual`

Import `CollatzArchive.TailDensity.Residue27Residual` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TailDensity/Residue27Residual.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzTailDensity.lean#L95-L99)

Imports [`CollatzArchive.TailDensity.EvenCount`](collatz-archive-components.md#module-9962c6332b50d026) · [`CollatzArchive.TailDensity.DensitySlack`](collatz-archive-components.md#module-2bf4f0f9b69ab1fd) · [`CollatzArchive.TailDensity.DensitySlackPays`](collatz-archive-components.md#module-3ff9bce27a0160d7)

- `CollatzTailDensity.residue27_residual` · proof
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Recovering Collatz Prefix Residues from Repeated Parity Factors](https://sci-layer.vercel.app/articles/collatz-parity-factor-residues) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-factor-residues) · [CCC](https://ccchallenge.org/#Manoharan2026p) | [Exact Seed Residues from Repeated Collatz Parity Factors](https://sci-layer.vercel.app/articles/collatz-repeat-parity) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-repeat-parity) · [CCC](https://ccchallenge.org/#Manoharan2026q) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work)
  - [#12](https://github.com/ilakkmanoharan/LemmaPilot/pull/12) (related pr) · [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (source pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr)
  - [LP11:D03](../collatz/graph.json)

<a id="module-3bc12f12eedd175a"></a>
## `CollatzTailDensity.shortcut`

Import `CollatzArchive.TailDensity.Shortcut` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TailDensity/Shortcut.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzTailDensity.lean#L12-L13)

- `CollatzTailDensity.shortcut` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Exact Seed Residues from Repeated Collatz Parity Factors](https://sci-layer.vercel.app/articles/collatz-repeat-parity) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-repeat-parity) · [CCC](https://ccchallenge.org/#Manoharan2026q) | [Collatz Geometry, Parity, and Descent](https://sci-layer.vercel.app/articles/collatz-geometry-parity-and-descent) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25134557) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-descent-geometry) · [CCC](https://ccchallenge.org/#Manoharan2026i) | [Finite Wave Damping and Parity Certificates for Collatz](https://sci-layer.vercel.app/articles/collatz-finite-wave-damping) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25139702) · [CCC](https://ccchallenge.org/#Manoharan2026w) | [Finite parity-witness counts and a pointwise restriction for Collatz](https://sci-layer.vercel.app/articles/collatz-parity-witness-counts) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25166722) · [CCC](https://ccchallenge.org/#Manoharan2026z) | [Recovering Collatz Prefix Residues from Repeated Parity Factors](https://sci-layer.vercel.app/articles/collatz-parity-factor-residues) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-factor-residues) · [CCC](https://ccchallenge.org/#Manoharan2026p) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#12](https://github.com/ilakkmanoharan/LemmaPilot/pull/12) (related pr) · [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (source pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#251049](https://github.com/lefttosolve2/open-math-agents/pull/251049) (graph related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#225197](https://github.com/lefttosolve2/open-math-agents/pull/225197) (graph related pr)
  - [LP7](../collatz/graph.json) · [LP11](../collatz/graph.json) · [R2.H2.R1.H3.R2.H2.R1.H2.R3](../collatz/graph.json)

<a id="module-b9f706df9545a90e"></a>
## `CollatzTailDensity.shortcut_prefix`

Import `CollatzArchive.TailDensity.ShortcutPrefix` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TailDensity/ShortcutPrefix.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/09b6343b52fe3870cc05109c9b4bf48b3610b124/research/collatz-repeat-residue/CollatzTailDensity.lean#L46-L81)

Imports [`CollatzArchive.TailDensity.Ordinary`](collatz-archive-components.md#module-f5ace855fc11991b) · [`CollatzArchive.TailDensity.Shortcut`](collatz-archive-components.md#module-3bc12f12eedd175a) · [`CollatzArchive.TailDensity.OddCount`](collatz-archive-components.md#module-2071824820537541) · [`CollatzArchive.TailDensity.EvenCount`](collatz-archive-components.md#module-9962c6332b50d026) · [`CollatzArchive.TailDensity.CountAdd`](collatz-archive-components.md#module-abd464a9e139e4cb) · [`CollatzArchive.TailDensity.CountOne`](collatz-archive-components.md#module-3470539071e60377) · [`CollatzArchive.TailDensity.EvenStep`](collatz-archive-components.md#module-ae8e00dc8965cab8) · [`CollatzArchive.TailDensity.OddStep`](collatz-archive-components.md#module-a81df4c7e75d1b7f)

- `CollatzTailDensity.shortcut_prefix` · proof
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Recovering Collatz Prefix Residues from Repeated Parity Factors](https://sci-layer.vercel.app/articles/collatz-parity-factor-residues) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-parity-factor-residues) · [CCC](https://ccchallenge.org/#Manoharan2026p) | [Exact Seed Residues from Repeated Collatz Parity Factors](https://sci-layer.vercel.app/articles/collatz-repeat-parity) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-repeat-parity) · [CCC](https://ccchallenge.org/#Manoharan2026q) | [Descent, Halving Blocks, and Valuation-Word Cutoffs for Collatz](https://sci-layer.vercel.app/articles/collatz-descent-valuation-word-cutoffs) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142251) · [CCC](https://ccchallenge.org/#Manoharan2026x) | [Orbit Growth, Cycle Certificates, and Descent Criteria for Collatz Maps](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25142260) · [CCC](https://ccchallenge.org/#Manoharan2026y) | [The Backward Collatz Fractal and the Problem of Descent](https://sci-layer.vercel.app/articles/backward-collatz-fractal-descent) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.backward-collatz-descent-fractal) · [CCC](https://ccchallenge.org/#Manoharan2026j) | [An Odd-Density Criterion for Collatz Convergence](https://sci-layer.vercel.app/articles/collatz-tail-density-equivalence) (related work)
  - [#12](https://github.com/ilakkmanoharan/LemmaPilot/pull/12) (related pr) · [#15](https://github.com/ilakkmanoharan/LemmaPilot/pull/15) (related pr) · [#251056](https://github.com/lefttosolve2/open-math-agents/pull/251056) (related pr) · [#278116](https://github.com/lefttosolve2/open-math-agents/pull/278116) (graph related pr) · [#251173](https://github.com/lefttosolve2/open-math-agents/pull/251173) (source pr) · [#248096](https://github.com/lefttosolve2/open-math-agents/pull/248096) (related pr) · [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443) (graph related pr)
  - [LP2:D02](../collatz/graph.json) · [LP11:D01](../collatz/graph.json)

<a id="module-c2629c0d85cd387a"></a>
## `LemmaPilot.Collatz.classicalConjecture`

Import `CollatzArchive.TernaryMaps.ClassicalConjecture` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryMaps/ClassicalConjecture.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/CollatzMaps.lean#L26-L29)

Imports [`CollatzArchive.TernaryMaps.ClassicalStep`](collatz-archive-components.md#module-c98b0509e1adacba) · [`CollatzArchive.TernaryMaps.Orbit`](collatz-archive-components.md#module-d4ae78cefc31fc32)

- `LemmaPilot.Collatz.classicalConjecture` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#11](https://github.com/ilakkmanoharan/LemmaPilot/pull/11) (related pr) · [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (source pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (graph related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (graph related pr)
  - [LP15](../collatz/graph.json)

<a id="module-aa8101af7b5520d5"></a>
## `LemmaPilot.Collatz.classical_simulates_shortcut`

Import `CollatzArchive.TernaryMaps.ClassicalSimulatesShortcut` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryMaps/ClassicalSimulatesShortcut.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/CollatzMaps.lean#L56-L62)

Imports [`CollatzArchive.TernaryMaps.ClassicalStep`](collatz-archive-components.md#module-c98b0509e1adacba) · [`CollatzArchive.TernaryMaps.ShortcutStep`](collatz-archive-components.md#module-a06cf6f07033dde5) · [`CollatzArchive.TernaryMaps.Orbit`](collatz-archive-components.md#module-d4ae78cefc31fc32)

- `LemmaPilot.Collatz.classical_simulates_shortcut` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#11](https://github.com/ilakkmanoharan/LemmaPilot/pull/11) (related pr) · [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (source pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (graph related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (graph related pr)
  - [LP15](../collatz/graph.json)

<a id="module-c98b0509e1adacba"></a>
## `LemmaPilot.Collatz.classicalStep`

Import `CollatzArchive.TernaryMaps.ClassicalStep` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryMaps/ClassicalStep.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/CollatzMaps.lean#L7-L10)

- `LemmaPilot.Collatz.classicalStep` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#11](https://github.com/ilakkmanoharan/LemmaPilot/pull/11) (related pr) · [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (source pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (graph related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (graph related pr)
  - [LP15](../collatz/graph.json)

<a id="module-47dc15588aea10d6"></a>
## `LemmaPilot.Collatz.classicalStep_pos`

Import `CollatzArchive.TernaryMaps.ClassicalStepPos` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryMaps/ClassicalStepPos.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/CollatzMaps.lean#L40-L43)

Imports [`CollatzArchive.TernaryMaps.ClassicalStep`](collatz-archive-components.md#module-c98b0509e1adacba)

- `LemmaPilot.Collatz.classicalStep_pos` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#11](https://github.com/ilakkmanoharan/LemmaPilot/pull/11) (related pr) · [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (source pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (graph related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (graph related pr)
  - [LP15](../collatz/graph.json)

<a id="module-d4ae78cefc31fc32"></a>
## `LemmaPilot.Collatz.orbit`

Import `CollatzArchive.TernaryMaps.Orbit` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryMaps/Orbit.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/CollatzMaps.lean#L21-L25)

- `LemmaPilot.Collatz.orbit` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#11](https://github.com/ilakkmanoharan/LemmaPilot/pull/11) (related pr) · [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (source pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (graph related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (graph related pr)
  - [LP15](../collatz/graph.json)

<a id="module-87d9ed7f98e1c6ee"></a>
## `LemmaPilot.Collatz.orbit_add`

Import `CollatzArchive.TernaryMaps.OrbitAdd` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryMaps/OrbitAdd.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/CollatzMaps.lean#L34-L39)

Imports [`CollatzArchive.TernaryMaps.Orbit`](collatz-archive-components.md#module-d4ae78cefc31fc32)

- `LemmaPilot.Collatz.orbit_add` · proof
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#11](https://github.com/ilakkmanoharan/LemmaPilot/pull/11) (related pr) · [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (source pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (graph related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (graph related pr)
  - [LP15](../collatz/graph.json)

<a id="module-13d65425521b3b44"></a>
## `LemmaPilot.Collatz.orbit_pos`

Import `CollatzArchive.TernaryMaps.OrbitPos` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryMaps/OrbitPos.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/CollatzMaps.lean#L50-L55)

Imports [`CollatzArchive.TernaryMaps.Orbit`](collatz-archive-components.md#module-d4ae78cefc31fc32)

- `LemmaPilot.Collatz.orbit_pos` · proof
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#11](https://github.com/ilakkmanoharan/LemmaPilot/pull/11) (related pr) · [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (source pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (graph related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (graph related pr)
  - [LP15](../collatz/graph.json)

<a id="module-a06cf6f07033dde5"></a>
## `LemmaPilot.Collatz.shortcutStep`

Import `CollatzArchive.TernaryMaps.ShortcutStep` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryMaps/ShortcutStep.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/CollatzMaps.lean#L11-L14)

- `LemmaPilot.Collatz.shortcutStep` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#11](https://github.com/ilakkmanoharan/LemmaPilot/pull/11) (related pr) · [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (source pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (graph related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (graph related pr)
  - [LP15](../collatz/graph.json)

<a id="module-771cb3cec614ed4b"></a>
## `LemmaPilot.Collatz.ternaryEntryConjecture`

Import `CollatzArchive.TernaryMaps.TernaryEntryConjecture` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryMaps/TernaryEntryConjecture.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/CollatzMaps.lean#L30-L33)

Imports [`CollatzArchive.TernaryMaps.TernaryStep`](collatz-archive-components.md#module-f6770d4a4aa9fd09) · [`CollatzArchive.TernaryMaps.Orbit`](collatz-archive-components.md#module-d4ae78cefc31fc32)

- `LemmaPilot.Collatz.ternaryEntryConjecture` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#11](https://github.com/ilakkmanoharan/LemmaPilot/pull/11) (related pr) · [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (source pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (graph related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (graph related pr)
  - [LP15](../collatz/graph.json)

<a id="module-f6770d4a4aa9fd09"></a>
## `LemmaPilot.Collatz.ternaryStep`

Import `CollatzArchive.TernaryMaps.TernaryStep` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryMaps/TernaryStep.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/CollatzMaps.lean#L15-L20)

- `LemmaPilot.Collatz.ternaryStep` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#11](https://github.com/ilakkmanoharan/LemmaPilot/pull/11) (related pr) · [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (source pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (graph related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (graph related pr)
  - [LP15](../collatz/graph.json)

<a id="module-7a1ed2aec71daa5f"></a>
## `LemmaPilot.Collatz.ternaryStep_pos`

Import `CollatzArchive.TernaryMaps.TernaryStepPos` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryMaps/TernaryStepPos.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/4e15fb470ba9bdfe1077a6d66c31285f8a19b18c/research/ternary-seven-cycle-least-period/CollatzMaps.lean#L44-L49)

Imports [`CollatzArchive.TernaryMaps.TernaryStep`](collatz-archive-components.md#module-f6770d4a4aa9fd09)

- `LemmaPilot.Collatz.ternaryStep_pos` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#11](https://github.com/ilakkmanoharan/LemmaPilot/pull/11) (related pr) · [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (source pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (graph related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (graph related pr)
  - [LP15](../collatz/graph.json)

<a id="module-5f5bcb079462675f"></a>
## `TernaryPhaseGaps.append`

Import `CollatzArchive.TernaryPhases.Append` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryPhases/Append.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L68-L73)

Imports [`CollatzArchive.TernaryPhases.Block`](collatz-archive-components.md#module-c704605fad392cd3) · [`CollatzArchive.TernaryPhases.Run`](collatz-archive-components.md#module-5bb956e62e6bb893)

- `TernaryPhaseGaps.append` · proof
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (graph related pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (source pr)
  - [LP15:D09](../collatz/graph.json)

<a id="module-6f06af86f3e63c92"></a>
## `TernaryPhaseGaps.arbitrary_five_step_blocks`

Import `CollatzArchive.TernaryPhases.ArbitraryFiveStepBlocks` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryPhases/ArbitraryFiveStepBlocks.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L83-L127)

Imports [`CollatzArchive.TernaryPhases.Block`](collatz-archive-components.md#module-c704605fad392cd3) · [`CollatzArchive.TernaryPhases.Run`](collatz-archive-components.md#module-5bb956e62e6bb893) · [`CollatzArchive.TernaryPhases.Shift`](collatz-archive-components.md#module-d96241ab82983a64) · [`CollatzArchive.TernaryPhases.Append`](collatz-archive-components.md#module-5f5bcb079462675f) · [`CollatzArchive.TernaryPhases.PowerInverse`](collatz-archive-components.md#module-4796bb3e2029b9d7)

- `TernaryPhaseGaps.arbitrary_five_step_blocks` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (graph related pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (source pr)
  - [LP15:D15](../collatz/graph.json)

<a id="module-c704605fad392cd3"></a>
## `TernaryPhaseGaps.Block`

Import `CollatzArchive.TernaryPhases.Block` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryPhases/Block.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L18-L20)

- `TernaryPhaseGaps.Block` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (graph related pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (source pr)
  - [LP15](../collatz/graph.json)

<a id="module-0ecdbf88e9c7dfae"></a>
## `TernaryPhaseGaps.block_exact`

Import `CollatzArchive.TernaryPhases.BlockExact` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryPhases/BlockExact.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L21-L29)

Imports [`CollatzArchive.TernaryPhases.Block`](collatz-archive-components.md#module-c704605fad392cd3)

- `TernaryPhaseGaps.block_exact` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (graph related pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (source pr)
  - [LP15:D10](../collatz/graph.json)

<a id="module-2d4e5839a692b2ad"></a>
## `TernaryPhaseGaps.block_growth`

Import `CollatzArchive.TernaryPhases.BlockGrowth` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryPhases/BlockGrowth.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L46-L49)

Imports [`CollatzArchive.TernaryPhases.Block`](collatz-archive-components.md#module-c704605fad392cd3)

- `TernaryPhaseGaps.block_growth` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (graph related pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (source pr)
  - [LP15:D12](../collatz/graph.json)

<a id="module-ad45294b97ba71c3"></a>
## `TernaryPhaseGaps.block_itinerary`

Import `CollatzArchive.TernaryPhases.BlockItinerary` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryPhases/BlockItinerary.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L30-L39)

Imports [`CollatzArchive.TernaryPhases.Block`](collatz-archive-components.md#module-c704605fad392cd3) · [`CollatzArchive.TernaryPhases.BlockExact`](collatz-archive-components.md#module-0ecdbf88e9c7dfae)

- `TernaryPhaseGaps.block_itinerary` · proof
  - `Classical.choice`, `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (graph related pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (source pr)
  - [LP15:D16](../collatz/graph.json)

<a id="module-bec6d7007f86d7b2"></a>
## `TernaryPhaseGaps.block_phase`

Import `CollatzArchive.TernaryPhases.BlockPhase` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryPhases/BlockPhase.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L40-L45)

Imports [`CollatzArchive.TernaryPhases.EvenPhase`](collatz-archive-components.md#module-91a13d186be3cf40) · [`CollatzArchive.TernaryPhases.Block`](collatz-archive-components.md#module-c704605fad392cd3)

- `TernaryPhaseGaps.block_phase` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (graph related pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (source pr)
  - [LP15:D11](../collatz/graph.json)

<a id="module-91a13d186be3cf40"></a>
## `TernaryPhaseGaps.evenPhase`

Import `CollatzArchive.TernaryPhases.EvenPhase` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryPhases/EvenPhase.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L10)

- `TernaryPhaseGaps.evenPhase` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (graph related pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (source pr)
  - [LP15](../collatz/graph.json)

<a id="module-e9905536ce3e0220"></a>
## `TernaryPhaseGaps.oddPhase`

Import `CollatzArchive.TernaryPhases.OddPhase` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryPhases/OddPhase.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L11-L12)

- `TernaryPhaseGaps.oddPhase` · def
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (graph related pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (source pr)
  - [LP15](../collatz/graph.json)

<a id="module-7924270fbe50ea0e"></a>
## `TernaryPhaseGaps.phase_cycles`

Import `CollatzArchive.TernaryPhases.PhaseCycles` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryPhases/PhaseCycles.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L13-L17)

Imports [`CollatzArchive.TernaryPhases.EvenPhase`](collatz-archive-components.md#module-91a13d186be3cf40) · [`CollatzArchive.TernaryPhases.OddPhase`](collatz-archive-components.md#module-e9905536ce3e0220)

- `TernaryPhaseGaps.phase_cycles` · proof
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (graph related pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (source pr)
  - [LP15:D08](../collatz/graph.json)

<a id="module-4796bb3e2029b9d7"></a>
## `TernaryPhaseGaps.power_inverse`

Import `CollatzArchive.TernaryPhases.PowerInverse` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryPhases/PowerInverse.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L74-L82)

- `TernaryPhaseGaps.power_inverse` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (graph related pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (source pr)
  - [LP15:D14](../collatz/graph.json)

<a id="module-5bb956e62e6bb893"></a>
## `TernaryPhaseGaps.Run`

Import `CollatzArchive.TernaryPhases.Run` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryPhases/Run.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L50-L53)

Imports [`CollatzArchive.TernaryPhases.Block`](collatz-archive-components.md#module-c704605fad392cd3)

- `TernaryPhaseGaps.Run` · inductive
  - No axioms. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (graph related pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (source pr)
  - [LP15](../collatz/graph.json)

<a id="module-d96241ab82983a64"></a>
## `TernaryPhaseGaps.shift`

Import `CollatzArchive.TernaryPhases.Shift` · [Lean source](../../lean/collatz-archive-components/CollatzArchive/TernaryPhases/Shift.lean)

[Pinned research source](https://github.com/ilakkmanoharan/open-math-agents/blob/0cf23fbb3c643a0d82860a1676dfacd5c072502d/research/ternary-phase-gaps/TernaryPhaseGaps.lean#L54-L67)

Imports [`CollatzArchive.TernaryPhases.Block`](collatz-archive-components.md#module-c704605fad392cd3) · [`CollatzArchive.TernaryPhases.Run`](collatz-archive-components.md#module-5bb956e62e6bb893)

- `TernaryPhaseGaps.shift` · proof
  - `Quot.sound`, `propext`. [Codespaces report](../../lean/modular-evidence/collatz-archive-components.jsonl)
  - [Collatz Curvature and the Ternary Seven-Cycle Conjecture](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25014267) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-curvature-ternary-seven-cycle) · [CCC](https://ccchallenge.org/#Manoharan2026g) | [A Lean Formalization of the Ternary Seven-Cycle's Least Period](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period) (related work) · [alphaXiv](https://www.alphaxiv.org/abs/2612.ternary-seven-cycle-least-period) · [CCC](https://ccchallenge.org/#Manoharan2026t) | [The Collatz Research Record: Reductions, Formal Proofs, and Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/collatz-research-record) (related work) · [Zenodo](https://doi.org/10.5281/zenodo.25143332) · [alphaXiv](https://www.alphaxiv.org/abs/2612.collatz-research-record) · [CCC](https://ccchallenge.org/#Manoharan2026aa) · [CCC](https://ccchallenge.org/#Manoharan2026v)
  - [#241198](https://github.com/lefttosolve2/open-math-agents/pull/241198) (related pr) · [#251078](https://github.com/lefttosolve2/open-math-agents/pull/251078) (graph related pr) · [#251065](https://github.com/lefttosolve2/open-math-agents/pull/251065) (graph related pr) · [#250974](https://github.com/lefttosolve2/open-math-agents/pull/250974) (related pr) · [#251061](https://github.com/lefttosolve2/open-math-agents/pull/251061) (source pr)
  - [LP15:D13](../collatz/graph.json)
