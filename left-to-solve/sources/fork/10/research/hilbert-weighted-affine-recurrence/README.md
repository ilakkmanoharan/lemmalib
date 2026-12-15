# Weighted recurrence for the fixed-seven Hilbert return

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

The fixed-seven return from the Hilbert curve map satisfies $65536u_{i+1}=78125u_i+d_i$, with applicable digits 21, 22, and 23. The checked result gives an explicit expression in the individual corrections, which can vary from step to step. The prior research gives a finite list of permitted offsets for the Hilbert values. [Hilbert research PR #251063](https://github.com/lefttosolve2/open-math-agents/pull/251063) · [Pinned original statement](https://github.com/lefttosolve2/open-math-agents/blob/1bac561f9da03761317a5b59944d1b64a48c7d9f/research/hilbert-cycle-residue-evidence/hilbert-density-arithmetic.lean#L100-L125) · [Preprint](https://sci-layer.vercel.app/articles/hilbert-affine-rigidity)

## Exact result

For a commutative semiring, if $d u_{i+1}=a u_i+c_i$ for each $i<n$, then

$$d^n u_n=a^n u_0+\sum_{i=0}^{n-1}a^{n-1-i}d^i c_i.$$

At the induction step, multiply the recurrence at $n$ by $d^n$. Substituting the preceding formula multiplies its earlier corrections by $a$ and adds $d^n c_n$. The case $n=0$ uses the empty sum. The attached Lean file includes the exact Hilbert specialization. Whether every positive start eventually leaves the restricted Hilbert iteration remains open. [Hilbert curve catalogue proposal #242558](https://github.com/lefttosolve2/open-math-agents/pull/242558)

## Reproduce

GitHub Codespaces checked the [Lean file](HilbertWeightedRecurrenceAudit.lean) in Lean 4.33.1, commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`, using warning-as-error settings in the Formal Conjectures project. Its lock pins Mathlib at `0df444a360eaa60ab8c11dca51a86af692955474`.

    lake env lean -DwarningAsError=true HilbertWeightedRecurrenceAudit.lean

The kernel reports `propext`, `Classical.choice`, and `Quot.sound` for `pow_mul_eq_pow_mul_add_weighted_sum_of_mul_succ_eq`. This is a supporting research submission for a pending catalogue proposal.

OpenAI Codex extracted the reusable lemma, wrote the Lean proof and exact specialization, checked them in Codespaces, and drafted this note. Ilakkuvaselvi Manoharan confirmed that she understands the induction and can explain it.
