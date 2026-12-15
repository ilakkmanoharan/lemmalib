# Lean foundations for residue-affine descent

December 14, 2026. Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA. [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416).

The declarations in [Descent.lean](Descent.lean) give generic tools for positive iterates, affine endpoint arithmetic, fixed-return equations, and nested sets. Applying them to a specific conjecture requires separate proofs of its hypotheses. This research record makes no claim of a new proof of a registered Left to Solve problem.

| Declaration in TensorGeometryRoadmap | Exact scope |
| --- | --- |
| energy_descent_implies_entry | For a positive-preserving map on the naturals, if every positive seed outside the target has a positive iterate that enters it or strictly lowers a natural-valued energy, every positive seed eventually enters. |
| eventual_descent_iff_entry | Taking the seed itself as energy gives equivalence between universal entry and a positive iterate giving either a smaller seed or target entry for each positive seed outside the target. |
| affine_compose | From D y = A x + B and m z = a y + b over the integers, derive (m D) z = (a A) x + (a B + D b). |
| affine_endpoint_descends_iff | Given D > 0 and D y = A n + B, the endpoint is smaller exactly when B < (D − A)n. |
| affine_whole_set_descends_iff | With D − A ≥ 0 and s a least member of the integer set, the affine strict inequality holds throughout the set exactly when it holds at s. |
| affine_nat_descent | If s ≤ n, A < D and B < s(D − A) in the naturals, then A n + B < D n. |
| cycle_equation | Over the integers the fixed affine return equation D n = A n + B is equivalent to (D − A)n = B. |
| least_stable_iff_common | For nested sets of naturals with explicitly supplied least members, those members are eventually constant exactly when a common member exists. |

GitHub Codespaces checked the exact source using Lean 4.33.1 (819816b2e0a3bf405af45ae5c7af2491d8f5bee6) and Mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474. The [axiom report](FOUNDATIONS-AXIOMS.txt) lists propext alone for affine_compose and affine_nat_descent and propext, Classical.choice, and Quot.sound for the other six printed declarations. Reproduce from the pinned Mathlib project directory.

    lake env lean /absolute/path/to/Descent.lean

## Published papers

- [Arithmetic Geometry of Collatz and Fifty-Nine Fractal-Inspired Dynamical Systems](https://sci-layer.vercel.app/articles/arithmetic-geometry-collatz-dynamics)
- [Tensor Powers, Polynomial Energies and Descent Certificates for Residue-Affine Dynamics](https://sci-layer.vercel.app/articles/tensor-powers-polynomial-energies-descent)
- [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees)
- [A Formal Certificate Architecture for Residue-Affine Descent](https://sci-layer.vercel.app/articles/formal-certificate-architecture-residue-affine-descent)
- [Periodic Orbits and Dynamical Zeta Functions of Residue-Affine Maps](https://sci-layer.vercel.app/articles/periodic-orbits-residue-affine-zeta)

Related classical Collatz work concerns the finite survivor-exhaustion reduction and finite odd-count descent. Those PRs concern their own exact statements. [Left to Solve #291754](https://github.com/lefttosolve2/open-math-agents/pull/291754), [Left to Solve #289230](https://github.com/lefttosolve2/open-math-agents/pull/289230).

OpenAI ChatGPT and Codex assisted with research drafting and formalization.
