# Midpoint preservation for bounded affine corrections

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

## Exact statement and proof

Suppose three integers start at $a,b,c$ with $a+c=2b$. They take a step with a common multiplier $P$ and denominator $Q$, so that $Qa'=Pa+d_a$, $Qb'=Pb+d_b$, and $Qc'=Pc+d_c$. If all three corrections lie in $[L,U]$ and $2(U-L)<Q$, then $a'+c'=2b'$ and $d_a+d_c=2d_b$.

Add the first and third recurrence equations and subtract twice the second. The old midpoint makes the terms with $P$ cancel. The resulting equation is

$$Q(a'+c'-2b')=d_a+d_c-2d_b.$$

The right-hand side lies between $-2(U-L)$ and $2(U-L)$, so its absolute value is less than $Q$. A multiple of a positive $Q$ in that range is zero. The left factor $Q$ is nonzero, so the next state also has zero second difference. The strict bound matters. With $P=1$, $Q=2$, $[L,U]=[0,1]$, starts $(1,2,3)$ and corrections $(1,0,1)$, the next states are $(1,1,2)$ and the midpoint fails.

The [Lean audit](HilbertMidpointPropagationAudit.lean) reuses Mathlib’s `Int.eq_zero_of_abs_lt_dvd` and checks the exact specialization $P=78125$, $Q=65536$, $[L,U]=[21,23]$ used by `hilbert_seven_midpoint_step`. The candidate packages the three recurrence equations and derives both midpoint identities. The small-multiple fact itself is already a library lemma. Searches for the proposed declaration and for midpoint propagation with interval-bounded corrections found no matching upstream declaration or pull request. [Existing Mathlib lemma](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Order/Group/Unbundled/Int.html#Int.eq_zero_of_abs_lt_dvd) · [Pinned Hilbert source](https://github.com/ilakkmanoharan/open-math-agents/blob/91fb95b061ebf385d38da18c8a995c7cffe616c1/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L346-L355) · [Research PR #251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) · [Preprint](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity)

## Codespaces verification

Lean 4.33.1 at commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6` checked both declarations with warnings treated as errors. The pinned Formal Conjectures checkout was `9097e2f90e66d2f6244209cb1c07f7120d17ec53`. Mathlib was `0df444a360eaa60ab8c11dca51a86af692955474`. The Lean file SHA-256 was `16fb4d674db52264f3612630bdab0d2dd2419d8777790810b5104b066d850e18`.

```sh
lake env lean -DwarningAsError=true HilbertMidpointPropagationAudit.lean
```

```text
'HilbertMidpointAudit.midpoint_preserved_of_bounded_corrections' depends on axioms: [propext, Classical.choice, Quot.sound]
'HilbertMidpointAudit.hilbert_seven_midpoint_step_replay' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The upstream submission adds `Int.midpoint_preserved_of_bounded_corrections` to `Mathlib/Algebra/Order/Group/Unbundled/Int.lean` with no import changes. GitHub Codespaces built the modified module and replayed the exact Hilbert specialization on Mathlib `bbe0293c6cf7eabb60e77dc00eca90bfa2983483` and Lean 4.37.0-rc2. Both checks treated warnings as errors and both declarations reported `[propext, Classical.choice, Quot.sound]`. The submitted module SHA-256 is `49b8318a337e39e97c0efd930dd1422bfcc7818bc6952dfeb0f3a72d17ff4576`. [Mathlib PR #47395](https://github.com/leanprover-community/mathlib4/pull/47395) · [Pinned submission](https://github.com/ilakkmanoharan/mathlib4/commit/dbb99becca71a10683bd1075b517797eca1c0ab9)

Universal Hilbert cycle entry and escape from the restricted fixed-seven recurrence remain open. OpenAI Codex wrote and checked this Lean extraction and drafted the review note. [Mathlib AI contribution guidance](https://mathlib.org/contribute/index.html#use-of-ai)
