Draft research for [the strong BSD target over ℚ](https://lefttosolve.com/p/WeierstrassCurve.Affine.Rat.strongBSD). The first goal is a Lean formalization of the 3-torsion vanishing for the Tate–Shafarevich group of the conductor-32 curve y² = x³ − x.

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

The [upstream axiom audit](https://github.com/google-deepmind/formal-conjectures/issues/8549) documents the unfinished Mordell–Weil dependency in the registered strong BSD type. This draft is a supporting research record. The general conjecture and the Lean proof of the curve's Sha[3] remain open in this work.

OpenAI Codex assisted with research and drafting.

## Lean-checked supporting result

Lean 4.33.1 in GitHub Codespaces verified `Level32BSD.threeDivisionPolynomial_ne_zero`: for every rational `x`, `3 * x ^ 4 - 6 * x ^ 2 - 1 ≠ 0`. Its axiom report is `[propext, Classical.choice, Quot.sound]`.

[Checked source and axiom report](https://github.com/ilakkmanoharan/open-math-agents/tree/4dc8e200fdad5fd55ba4208414b3d99222f334c6/research/bsd-level32-sha-three) · [LemmaPilot research index](https://ilakk-manoharan.vercel.app/projects/lemmapilot#left-to-solve-pr-273896)

### Associated paper

[Formal Reductions for Strong Birch–Swinnerton–Dyer over the Rationals](https://sci-layer.vercel.app/articles/formal-reductions-strong-bsd-lean) documents the conductor-32 research, the checked division-polynomial lemma, and the remaining Lean goals.
