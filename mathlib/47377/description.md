Add `BinaryTree.numLeaves_le_two_pow_height` next to `height_le_numNodes`. At a node, each child's height is bounded by the larger child height. Induction bounds each child’s leaf count by the same power of two, and adding the bounds gives the claim.

This contribution generalizes the depth count used in the adaptive binary expansion of the SAT formalization. A full expansion to depth `d` attains equality. [Original checked declaration](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatBoundary.lean#L508-L524) · [Paper](https://sci-layer.vercel.app/articles/residual-compression-p-versus-np)

---
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

GitHub Codespaces elaborated the patched `Mathlib.Data.Tree.Basic` and checked the full-depth specialization with Lean 4.37.0-rc2 at Mathlib `6111d4cc`. The new theorem reports `[propext, Classical.choice, Quot.sound]`.

OpenAI Codex wrote the adaptation and supporting specialization, ran the Lean checks, and drafted this technical description. Ilakkuvaselvi Manoharan reviewed the proof and confirmed that she can explain it.
