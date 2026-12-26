# Bounded forward descent on a finite trace

Ilakkuvaselvi Manoharan  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

Let $f$ take natural-number indices to a preorder and fix a finite starting interval $[i,n]$. Suppose that whenever $i\le j$ and $j+h\le n$, there exists $j<k\le j+h$ with $f(k)\le f(j)$. Then there is an index $j\in[i,n]$ with $n<j+h$ and $f(j)\le f(i)$.

Choose the greatest index $j\in[i,n]$ whose value is at most $f(i)$. Such an index exists because $i$ qualifies. If $j+h\le n$, its forward witness $k$ lies in the interval. Transitivity says $f(k)\le f(i)$, so $k$ also qualifies and contradicts the choice of $j$. This proof uses `Nat.findGreatest` for the greatest eligible index.

The new statement allows any starting index and weak inequalities for the values. The [Lean audit](CollatzBoundedDescentAudit.lean) uses it to reproduce precisely the strict, zero-start statement `CollatzRoadmap.last_window_of_bounded_descent`. The earlier result supplies the finite trace argument in the fixed-horizon obstruction for logarithmic Collatz potentials. The orbit calculation and real logarithmic estimate are in the paper proof. [Left to Solve #278106](https://github.com/lefttosolve2/open-math-agents/pull/278106) · [Pinned original proof](https://github.com/lefttosolve2/open-math-agents/blob/1463adbc54cd37a39439412615693e148c88ef78/research/collatz-log-potential-fixed-horizon/Formal/FixedHorizon.lean) · [Research preprint](https://sci-layer.vercel.app/articles/collatz-orbit-growth-and-cycle-certificates)

The source review set aside the finite-prefix uniformization from stopped transport and the general well-founded iterate implication in finite survivor exhaustion. These use the existing finite and order APIs or the already-submitted rank-descent theorem. The bounded-horizon result uses a distinct finite trace hypothesis and supplies a final window witness. [Stopped transport #278104](https://github.com/lefttosolve2/open-math-agents/pull/278104) · [Survivor exhaustion #289150](https://github.com/lefttosolve2/open-math-agents/pull/289150) · [Mathlib rank descent #47363](https://github.com/leanprover-community/mathlib4/pull/47363)

GitHub Codespaces built the exact patched `Mathlib.Order.Nat` module and rechecked the strict source specialization by importing that module. Both ran with warnings treated as errors at Mathlib `bbe0293c6cf7eabb60e77dc00eca90bfa2983483` and Lean 4.37.0-rc2, commit `97c12b4b3a30da846df0acb6ea9bedffa21428ea`. The module and audit SHA-256 values are `7f8ad7d51ad69d02e41a837f211a001fef26a3093cfb0b8663d7d8069135a4e6` and `c27ca9e1d36146191538858c39a79639a4d7832a4d3312d3049b76804cff0ec9`.

```text
'Nat.exists_le_in_final_window_of_bounded_descent' depends on axioms: [propext, Classical.choice, Quot.sound]
'last_window_of_bounded_descent_replay' depends on axioms: [propext, Classical.choice, Quot.sound]
```

OpenAI Codex assisted with searching for overlapping library results, writing the general proof and replay, verification, and drafting. [Mathlib PR #47397](https://github.com/leanprover-community/mathlib4/pull/47397) · [Pinned change](https://github.com/ilakkmanoharan/mathlib4/commit/94b84b299da3d6c95a3f03ae471dcec062b9a9a6)
