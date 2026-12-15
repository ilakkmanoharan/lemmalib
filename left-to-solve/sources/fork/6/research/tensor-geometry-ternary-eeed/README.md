# Sharp descent after three expansions in the ternary seven-cycle map

December 14, 2026 · Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

On the ternary map, branch 0 maps $n$ to $n/3$, branch 1 maps $n$ to $(4n+8)/3$, and branch 2 maps $n$ to $(4n+1)/3$, according to the residue of the current state modulo 3. If the first three labels lie in $\{1,2\}$ and the fourth is 0, every positive seed strictly descends after four steps except $n=4$, which maps to 5 on the published seven-cycle. Among admissible seeds, the sharp uniform threshold is 5. [Left to Solve proposal #241198](https://github.com/lefttosolve2/open-math-agents/pull/241198).

The source roadmap supplied the uniform threshold 18 by bounding the affine offset by 296. The exact offset $B=16a+12b+9c$, with each offset equal to 8 for label 1 and 1 for label 2, gives endpoint $(64n+B)/81$ and admissibility class $n\equiv-19B\pmod{81}$. [Source roadmap](https://chatgpt.com/share/6b205b03-9194-83e9-a2cf-4e2dda1b088e).

| Word | Least positive seed | Endpoint |
| --- | ---: | ---: |
| `1110` | 46 | 40 |
| `1120` | 28 | 25 |
| `1210` | 22 | 20 |
| `1220` | 4 | 5 |
| `2110` | 68 | 56 |
| `2120` | 50 | 41 |
| `2210` | 44 | 36 |
| `2220` | 26 | 21 |

Adding 81 to a seed adds 64 to its endpoint. Thus the initial upward block in the `1220` class becomes descending on its next and all later representatives. The [manuscript](manuscript.tex) supplies the terminal congruence proof, the shorter-run cases, and the strict growth of a complete block with four or more expansions.

This finite-pattern result supports the proposal. Universal entry and orbit-wide control of longer expanding runs remain open. Earlier work checked the designated cycle's least period and established arbitrary finite expanding runs. OpenAI Codex assisted with research and drafting. [Original ternary preprint](https://sci-layer.vercel.app/articles/collatz-curvature-and-ternary-seven-cycle), [least-period formalization](https://sci-layer.vercel.app/articles/ternary-seven-cycle-least-period).

## Formal evidence

Lean 4.33.1 checked `TensorGeometryRoadmap.ternary_eeed_descends_iff` and `ternary_eeed_exception` in GitHub Codespaces, together with `ternary_step_upper` and `ternary_three_expansion_bound`. The main theorem assumes the actual three expansion labels and final contracting label for the map. Its endpoint descends if and only if the seed differs from 4. The sharp theorem uses the arithmetic bound from 18 onward and checks smaller cases by kernel reduction. The first three declarations in the axiom ledger use `propext` and `Quot.sound`. `ternary_eeed_exception` has no axiom dependencies. The exact table of eight residue classes is proved in the manuscript.

Reproduce from the evidence directory in a GitHub Codespace with Lean 4.33.1, commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`.

```sh
lean +leanprover/lean4:v4.33.1 TernaryEEED.lean
```
