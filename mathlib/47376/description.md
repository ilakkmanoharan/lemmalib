Add two `SimpleGraph.commonNeighbors` lemmas. Two distinct common neighbors of distinct `a` and `b` would give a four-cycle `a, x, b, y, a`. A local no-four-cycle hypothesis therefore makes the common-neighbor set subsingleton. The extended-girth corollary derives that local hypothesis from `5 ≤ G.egirth`, including the acyclic case.

The local form supplies the graph lemma behind the fixed-anchor step of the SAT formalization. [Original checked declarations](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatTseitinBoundarySupports.lean#L7-L37) · [Paper](https://sci-layer.vercel.app/articles/high-girth-tseitin-cache)

---
Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

GitHub Codespaces compiled the patched `Mathlib.Combinatorics.SimpleGraph.Girth` and checked the fixed-anchor specialization with Lean 4.37.0-rc2 at Mathlib `6111d4cc`. Both new theorems report `[propext, Classical.choice, Quot.sound]`.

OpenAI Codex wrote the adaptation and supporting specialization, ran the Lean checks, and drafted this technical description. Ilakkuvaselvi Manoharan reviewed the proofs and confirmed that she can explain them.
