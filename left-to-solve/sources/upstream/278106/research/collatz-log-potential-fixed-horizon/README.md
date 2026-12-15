# A fixed-horizon obstruction for logarithmic Collatz potentials

**Ilakkuvaselvi Manoharan**  
Independent Researcher, Naperville, Illinois, USA  
[ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

Let $T$ denote the shortcut Collatz map. It takes even $x$ to $x/2$ and odd $x$ to $(3x+1)/2$.

## Statement

Fix an integer $h\ge1$ and a real-valued function $e$ on the positive integers with $\sup_x|e(x)|<\infty$. Define $V(x)=\log_2(x)+e(x)$. There is some $x>1$ for which $V(T^j x)\ge V(x)$ for every $j\in[1,h]$.

The finite-trace obstruction also applies to the corresponding odd-to-odd map. The proof works for a fixed $h$ and arbitrary bounded $e$, including corrections that depend on the entire input.

## Proof

Let $E$ be a uniform bound for $|e|$. For $k\ge2$, put $n=2^k-1$. An induction using the shortcut odd branch gives $T^i n=3^i2^{k-i}-1$ for $0\le i\le k$. Each state before time $k$ is odd, and all the states in this trace exceed 1. Since $T^i n\ge(3/2)^i n$, the final window $k-h<i\le k$ has

$$V(T^i n)-V(n)\ge i\log_2(3/2)-2E>0$$

once $k$ is sufficiently large. Suppose every $x>1$ has a descent witness $j$ with $1\le j\le h$. When applied to the trace, these witnesses can be chained while the current time $i$ satisfies $i+h\le k$. Each increases the time by at least one and strictly decreases the potential. The chain therefore ends at some time in the final window with potential at most its initial value. This contradicts the displayed inequality. In the odd-to-odd clock, the first $k-1$ transitions of the same trace each have valuation one, which gives the same contradiction with a final window ending at $k-1$.

## Lean evidence

`Formal/FixedHorizon.lean` checks `CollatzRoadmap.last_window_of_bounded_descent` and `CollatzRoadmap.no_bounded_descent_of_high_final_window` for a trace valued in a preorder. These declarations cover the finite chaining and contradiction. The explicit Collatz trace and the real logarithm estimate are supplied in the paper proof above.

Use `lake env lean -j 1 -DautoImplicit=false -DrelaxedAutoImplicit=false /absolute/path/to/Formal/FixedHorizon.lean` in the pinned Mathlib project and inspect `Formal/AXIOMS.txt` for the toolchain and report.

## Open hypothesis and prior work

The open hypothesis is that a specified natural-valued rank has a strict eventual drop after some positive, possibly seed-dependent number of shortcut steps from every $x>1$. Such a rank would imply Collatz convergence by well-founded induction on its values. The first hitting time to 1 gives a rank if convergence is already assumed. The obstruction above establishes the failure of the fixed-horizon condition for bounded logarithmic corrections. Manoharan's earlier work records the increasing-prefix family and the conditional rank principle. [Earlier geometric descent research](https://sci-layer.vercel.app/articles/three-dimensional-collatz-descent) · [Pinned ordinary rank theorem](https://github.com/ilakkmanoharan/SciLayer/blob/30ad49506e271e829aeccd7b0f6080248d192d9e/content/articles/collatz-geometric-descent-research-note/GeometricDescent.lean)

This supporting research submission follows the [shared energy-method discussion](https://chatgpt.com/share/6b1df6ea-6fa8-83ea-bef9-ebb77dd7d69d). OpenAI Codex assisted with derivation, exposition, and Lean formalization.
