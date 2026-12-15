# Arithmetic progressions of identity returns for residue-affine maps

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

December 15, 2026. This note formalizes the arithmetic progression in the identity-return case of *Periodic Orbits and Dynamical Zeta Functions of Residue-Affine Maps*. [SciLayer preprint](https://sci-layer.vercel.app/articles/periodic-orbits-residue-affine-zeta) · [Zenodo archive](https://doi.org/10.5281/zenodo.25213328)

## Statement and proof

Let (mge2), let (T) be a residue-affine self-map of the positive integers, and fix a prescribed residue word (r_0,ldots,r_{k-1}). The numerator for its (j)-step affine expression is (A_j x+B_j) with denominator (m^j). The paper's periodic-word test represents realization of the word by
[
m^{j+1}mid A_j x+B_j-m^j r_j qquad (0le j<k).
]
The return equation is ((m^k-A_k)x=B_k).

Suppose (n>0) realizes the word, (A_k=m^k), and (B_k=0). At every prefix, replacing (n) with (n+t m^k) adds (A_j t m^k) to the divisibility expression. Because (j<k), its modulus (m^{j+1}) divides (m^k). All prefix congruences therefore persist. The return equation holds identically, so every (n+t m^k) for (tinmathbb N) realizes the word and lies in (operatorname{Fix}(T^k)). These starts are positive and strictly increasing in (t). This case permits infinitely many fixed points of the iterate, even if the prescribed word has shorter least period. Coprimality of the branch multipliers plays no role in this argument.

## Lean verification and scope

[IdentityReturn.lean](IdentityReturn.lean) formalizes the cleared arithmetic statements. `ResidueAffineReturns.admissible_lift` proves preservation of every prefix congruence. `ResidueAffineReturns.identity_return_progression` proves strict monotonicity, positivity and the return predicate for every point of the progression. Its Lean statement accepts any positive integer (m), which includes the paper's domain (mge2). [Per-declaration axiom report and replay instructions](AXIOMS.txt)

The identification with (operatorname{Fix}(T^k)) uses the preprint's proof that the cleared congruences and return equation characterize actual iterates. The Lean file works with those arithmetic predicates. The preprint establishes the analytic zeta-function statements on paper. Determining which words admit identity returns for arbitrary lengths and excluding all competing cycles remain separate questions. This PR records the result as research evidence without requesting a checker verdict or points.

The related [foundations PR #8](https://github.com/ilakkmanoharan/open-math-agents/pull/8) proves the algebraic cycle equation. This note proves that, in its identity case, all the intermediate admissibility conditions persist on a strictly increasing progression. Classical cycle equations appear in Böhm and Sontacchi (1978), and Lagarias (1985) discusses generalized Collatz maps. [Böhm–Sontacchi](https://www.bdim.eu/item?fmt=pdf&id=RLINA_1978_8_64_3_260_0) · [Lagarias](https://doi.org/10.2307/2322189)

OpenAI Codex assisted with formalization, verification, and drafting.
