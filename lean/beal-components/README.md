# Beal proof components

**Ilakkuvaselvi Manoharan** · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

The package splits Beal normalization, local congruence arithmetic, conditional Diophantine bridges, and the registered modulo-16 and quartic evidence into declaration-sized imports. The three branches used by normalized Beal composition have separately reusable hypothesis definitions. The registered modulo-16 reduction uses the same arithmetic modules as the local residue analysis where the original proof text agrees.

Use the [component register](component-map.json) for direct module imports, original line ranges, paper links, related PRs, and kernel declaration names. Open branch conditions are propositions recorded as definitions. The proof of the exact registered implication takes its three branch conditions as arguments.

| Area | Examples and evidence |
| --- | --- |
| Normalization and composition | [Admissible exponents](BealComponents/Arithmetic/Admissible.lean) · [Normalization equivalence](BealComponents/SignatureAssembly/NormalizedBealIff.lean) · [Branch assembly](BealComponents/SignatureAssembly/BealOfNamedBranches.lean) · [Paper](https://sci-layer.vercel.app/articles/beal-normalization-and-branch-interfaces) |
| Congruence certificates | [Primitive residue obstruction](BealComponents/Obstructions/PrimitiveResiduesEveryModulus.lean) · [Combined sieve survivors](BealComponents/Residues/Signature3511AllPlacementsPassCombinedSieve.lean) · [Paper](https://sci-layer.vercel.app/articles/beal-local-residue-certificates) |
| Registered reductions | [Three modulo-16 hypotheses and the implication](BealComponents/Registered/Modulo16/) · [Exact merged PR](https://github.com/lefttosolve2/open-math-agents/pull/291799) · [Paper](https://sci-layer.vercel.app/articles/beal-mod16-fourth-power-reduction) |
| Finite proofs | [Reusable mod-5 table](BealComponents/Registered/Quartic/ResiduesMod5.lean) · [Exact mod-5 exclusion](BealComponents/Registered/Quartic/ExactExclusionMod5.lean) · [Merged replacement PR and prior proof credit](https://github.com/lefttosolve2/open-math-agents/pull/248456) |

Open a GitHub Codespace and use the Lean toolchain recorded in `lean-toolchain`. `lake build` selects the full pinned Formal Conjectures dependency. For a focused trust-zero replay, use `python3 verify_exact.py --formal-conjectures /path/to/pinned/checkout --output /tmp/beal-audit.json` with the pinned Mathlib cache available in that checkout. The focused replay compiles the unchanged Formal Conjectures proposition definition extracted at the pin, compiles each component against its declared imports, and audits allowed axiom dependencies. Add `--baseline-root /path/to/lemmalib` to compare public theorem signatures and definition bodies against the retained Lean sources. The exact Left to Solve parent propositions are copied from pinned sources listed in the register.

[Beal dependency graph](../../reasoningtraces/beal/) · [Independent verification of OpenAI’s separate proof](https://math.mit.edu/~drew/beal/)
