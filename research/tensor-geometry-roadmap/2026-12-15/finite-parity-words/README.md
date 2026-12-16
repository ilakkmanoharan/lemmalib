# Finite shortcut Collatz parity words and descent tests

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 15, 2026. [ParityWord.lean](ParityWord.lean) is a supplementary formalization for the tensor-geometry roadmap. OpenAI Codex assisted with mathematical exposition, Lean drafting, and Codespaces verification.

## Exact scope

| Roadmap item | Source statement |
| --- | --- |
| TG-001 | `iterate_pos` proves positivity of every shortcut iterate of a positive seed. `parityWord_append` and `parityWord_prefix` give concatenation and truncation. The empty word is the defining length-zero case. |
| TG-002 | `parity_eq_iff_modEq` identifies parity equality with natural-number congruence. `unique_parity_residue` constructs the canonical representative of each finite Boolean word and proves uniqueness. `parityResidueEquiv` gives the resulting equivalence. |
| TG-003 | `iterate_eq_affine_word` and `iterate_eq_affine_quotient` give the endpoint identity for every seed and horizon. `affineCorrection_append_bit` proves the exact recurrence for appending one bit. |
| TG-004 | `AffineBlock.comp_assoc`, `AffineBlock.identity_comp`, `AffineBlock.comp_identity` and `toAffineBlock_append` give the composition laws and their compatibility with word concatenation. |
| TG-005 | `parityWord_lift` shows that a shift by a multiple of `2^k` preserves the prefix. `iterate_lift` gives the exact endpoint shift, and `next_parity_flip` gives opposite next bits at the two lifts. |
| TG-006 | `descent_iff_affine_inequality`, `descent_threshold` and `noncontracting_word_no_descent` give the signed-margin test, its integer-division threshold when the margin is positive, and the noncontracting case. |
| TG-007 | `Survives k n` requires `2 ≤ n` and `n ≤ shortcutCollatz^[j] n` for every `j ≤ k`. `survives_mono` and `survivorSet_nested` give nesting. Including time zero adds the reflexive inequality `n ≤ n`. |
| TG-008 | `survives_iff_all_prefix_inequalities` tests survival using every realized prefix. `survives_iff_contracting_thresholds` expresses the same condition as an intersection of upper bounds on just the contracting prefixes. |

## Proof

Write \(T\) for the shortcut map. On a realized word of length \(k\) with odd count \(s\) and affine correction \(B\), the endpoint satisfies \(2^k T^k(n)=3^s n+B\). For successive cleared affine steps \(D y=Ax+B\) and \(d z=ay+b\), multiplication and substitution give \(dD z=aA x+aB+Db\). This gives the affine word identity by induction and shows that appending an even step leaves \(B\) fixed, while appending an odd step replaces it by \(3B+2^k\).

Replacing \(n\) by \(n+2^k q\) preserves the first \(k\) parities. Apply the one-step shift rule and induct, with the shift divided by two at each step and multiplied by three at each odd step. The endpoint changes by \(3^s q\). In particular the two canonical lifts \(r\) and \(r+2^k\) of a representative \(r<2^k\) have opposite next parity bits. Beginning with the empty word, each extension selects one lift. This proves existence and uniqueness of the representative below \(2^k\) for every length-\(k\) word, and shift invariance gives the equivalence with congruence.

Multiplication by the positive denominator shows that strict descent is equivalent to \(B<(2^k-3^s)n\). If the margin \(2^k-3^s\) is nonpositive, its product with a natural seed is at most zero while \(B\ge 0\). If the margin is positive, integer division translates strict descent into \(n>\lfloor B/(2^k-3^s)\rfloor\). Intersect the complementary upper bounds across all contracting prefixes to obtain the finite survival test.

Universal survivor exhaustion remains open. The registered ordinary-time reduction has its own exact premise. [Left to Solve #291754 at the recorded head](https://github.com/lefttosolve2/open-math-agents/pull/291754/commits/c9a3cd244a0e9ef862669f790d0bae822648e17a)

## Kernel verification

GitHub Codespaces checked the exact source with Lean 4.37.0 (`8ace68f13a4e75a6379035dc8cb6366221ca8c1d`) and Mathlib `6408e0d10833c16455b8e3be458cb490d255ff9a`. The command below passed with warnings treated as errors. The 28 declarations printed in the [kernel report](AXIOMS.txt) use only `propext`, `Classical.choice`, and `Quot.sound`, in the combinations listed there. [Pinned Mathlib revision](https://github.com/ilakkmanoharan/mathlib4/commit/6408e0d10833c16455b8e3be458cb490d255ff9a)

```sh
lake env lean -j 4 -DautoImplicit=false -DrelaxedAutoImplicit=false -DwarningAsError=true /absolute/path/to/ParityWord.lean
```

## Prior work

The TG-002 equivalence between equal finite parity observations and seed congruence already has a checked shortcut-Collatz specialization over the integers. The Mathlib adaptation was built in Codespaces at the pinned PR head. The corresponding PR was closed unmerged. [Mathlib #47372](https://github.com/leanprover-community/mathlib4/pull/47372) · [Earlier downstream natural-number parity coding](https://github.com/opfromthestart/lean-collatz/blob/master/Collatz/TerrasMod.lean)

Classical parity coding and finite stopping-time formulas are credited to Terras, with the adic framework developed by Bernstein and Lagarias. General residue-affine recurrence and kernel evidence are already documented in the December 14 release. [Terras](https://doi.org/10.4064/aa-30-3-241-252) · [Bernstein and Lagarias](https://doi.org/10.4153/CJM-1996-060-X) · [Earlier verified foundations](https://github.com/ilakkmanoharan/open-math-agents/pull/8)

- [Arithmetic Geometry of Collatz and Fifty-Nine Fractal-Inspired Dynamical Systems](https://sci-layer.vercel.app/articles/arithmetic-geometry-collatz-dynamics) · [Zenodo version DOI](https://doi.org/10.5281/zenodo.25213063)
- [Adic Geometry and Least-Representative Growth in Collatz Survivor Trees](https://sci-layer.vercel.app/articles/adic-geometry-collatz-survivor-trees) · [Zenodo version DOI](https://doi.org/10.5281/zenodo.25213277)
