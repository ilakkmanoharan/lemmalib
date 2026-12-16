# Finite parity precision and a quotient obstruction for shortcut Collatz

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

Write $C(n)=n/2$ for even $n$ and $C(n)=(3n+1)/2$ for odd $n$. Let $w_k(n)$ be the parity word of the first $k$ inputs $n,C(n),\ldots,C^{k-1}(n)$, with the empty word at $k=0$.

## UAC-086 · Remaining residue precision

For every $k,n,m\in\mathbb N$, if $n\equiv m\pmod{2^k}$, then $w_k(n)=w_k(m)$ and $C^j(n)\equiv C^j(m)\pmod{2^{k-j}}$ for every $j\le k$. The declaration `finiteParityPrecision` uses the earlier equivalence between matching finite words and matching residues. Split each common word at position $j$, cancel the common prefix, then apply the equivalence to the suffixes at $C^j(n)$ and $C^j(m)$. Classical parity coding is credited in the prior work. [Pinned `ParityWord.lean`](https://github.com/ilakkmanoharan/open-math-agents/blob/2fe4a90855e8cc1564063cd1638a77f70adcaa50/research/tensor-geometry-finite-parity-words/ParityWord.lean) · [LemmaPilot #38](https://github.com/ilakkmanoharan/LemmaPilot/pull/38) · [Terras](https://doi.org/10.4064/aa-30-3-241-252)

## UAC-087 · Fixed power-of-two modulus

For every $k\ge1$, the positive starts $n=2^k$ and $m=2^{k+1}$ have identical residues modulo $2^k$. Their first images $2^{k-1}$ and $2^k$ have distinct residues. The witness theorem is `fixedPowerTwoObstruction`. Its consequence `noFixedPowerTwoFactor` excludes a map $G\colon\mathbb N\to\mathbb N$ satisfying $q(C(x))=G(q(x))$ for all $x$, where $q(x)=x\bmod 2^k$. The claim concerns this fixed residue map. The finite precision in UAC-086 varies with the horizon.

## UAC-088 · Specialization of earlier checked work

For any $F\colon\mathbb N\to\mathbb N$ that preserves positivity and any target $A\subseteq\mathbb N$, suppose every positive $n\notin A$ has an iterate $F^j(n)<n$ with $j>0$. Then every positive $n$ reaches $A$ at some time $t\ge0$. `reachesTargetOfStrictDescent` specializes the earlier energy-rank theorem with rank $V(n)=n$. `shortcutReachesOneOfStrictDescent` takes $F=C$ and $A=\{1\}$. Strict descent from every shortcut Collatz start greater than 1 remains open here. [Pinned `Descent.lean`](https://github.com/ilakkmanoharan/open-math-agents/blob/29474376dda155ded3d9245fa5822212b6aa12b6/research/tensor-geometry-descent-foundations/Descent.lean) · [LemmaPilot #32](https://github.com/ilakkmanoharan/LemmaPilot/pull/32)

## Reproduction and scope

From Formal Conjectures at commit `9097e2f90e66d2f6244209cb1c07f7120d17ec53` in GitHub Codespaces, with its Mathlib cache available, put the two pinned dependency sources and `SymbolicCollatz.lean` in a shared directory. Set `evidence` to its absolute path and run:

```bash
export LEAN_PATH="$evidence${LEAN_PATH:+:$LEAN_PATH}"
lean_flags=(--root="$evidence" -j 2 -DElab.async=false -DautoImplicit=false
  -DrelaxedAutoImplicit=false -DwarningAsError=true)
lake env lean "${lean_flags[@]}" -o "$evidence/ParityWord.olean" "$evidence/ParityWord.lean"
lake env lean "${lean_flags[@]}" -o "$evidence/Descent.olean" "$evidence/Descent.lean"
lake env lean "${lean_flags[@]}" "$evidence/SymbolicCollatz.lean"
```

The compilation passed on Lean 4.33.1 with Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`. Each declaration uses `propext`, `Classical.choice`, and `Quot.sound`. No exact Left to Solve checker target was identified for these statements. OpenAI Codex assisted with drafting and verification. [Kernel output](SymbolicCollatz.axioms.txt)
