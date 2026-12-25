---
title: "Recursive metric limits, curvature blow-up and dimension stability"
subtitle: "Metric distortion, snowflaking and collapse | Research preprint II"
author: "Ilakkuvaselvi Manoharan"
date: "24 December 2026"
geometry: margin=0.95in
fontsize: 11pt
colorlinks: true
---


# Abstract

We investigate how recursive metric changes can modify observable spatial distances without changing underlying topology. A summable logarithmic distortion budget yields a nondegenerate limiting metric, with explicit bi-Lipschitz comparison and preservation of Hausdorff dimension. Conversely, snowflaking can change Hausdorff dimension at fixed topology, but generally destroys the length-space structure. An explicit bounded conformal recursion has convergent endpoint distance and divergent pointwise curvature. Product collapse illustrates a singular metric limit in which the limiting topological dimension can drop. These elementary constructions delineate the assumptions required for a rigorous recursive spacetime model. They are not a solution of the Einstein equations.

**Keywords:** metric convergence; recursive distortion; Hausdorff dimension; conformal curvature; Gromov–Hausdorff collapse.

# 1. A summable distortion reduction

On a fixed set $X$, suppose $d_n$ are metrics such that for every $x,y$ and $n$,

$$e^{-a_n}d_n(x,y)\le d_{n+1}(x,y)\le e^{a_n}d_n(x,y),$$

where $a_n\ge0$ and $A=\sum_{n\ge0}a_n<\infty$. Iteration gives $e^{-A}d_0\le d_n\le e^Ad_0$. For $m>n$, put $A_{n,m}=\sum_{j=n}^{m-1}a_j$. Then

$$|d_m(x,y)-d_n(x,y)|\le(e^{A_{n,m}}-1)e^Ad_0(x,y).$$

The right-hand side tends to zero uniformly over pairs in any $d_0$-bounded set. Completeness of the real numbers gives a pointwise limit $d_\infty$. Passing to limits in symmetry and triangle inequalities yields a metric, since $d_\infty(x,y)\ge e^{-A}d_0(x,y)>0$ when $x\ne y$. It is bi-Lipschitz to $d_0$ and has the same topology and Hausdorff dimension. This reduction is independent of a choice of smooth structure. It does not demonstrate convergence of geodesics, curvature tensors, volume measures or field-equation solutions.

For positive quadratic forms $g_n$ on a fixed finite-dimensional tangent space, the analogous Loewner order condition $(1-\epsilon_n)g_n\le g_{n+1}\le(1+\epsilon_n)g_n$ with $0\le\epsilon_n<1$ and $\sum\epsilon_n<\infty$ gives a strictly positive lower product and finite upper product. In a fixed reference inner product, the increment has operator norm bounded by $\epsilon_n\|g_n\|$, so the forms converge in operator norm. With uniform budgets one obtains uniform positive-definite limits across the underlying region, but convergence of derivatives is not implied. The argument is not for indefinite Lorentzian forms.

# 2. A fixed-topology dimension-change model

For a metric $d$ and $0<\alpha<1$, the snowflake $d_\alpha=d^\alpha$ is a metric by subadditivity of the concave power. Open balls satisfy $B_{d_\alpha}(x,r)=B_d(x,r^{1/\alpha})$; topology is unchanged. Diameters transform by a power, so using diameter-based, unnormalized Hausdorff contents the $s$-dimensional cover sums for $d_\alpha$ equal the $\alpha s$-dimensional sums for $d$. Taking the covering threshold to zero gives

$$\dim_H(X,d_\alpha)=\dim_H(X,d)/\alpha.$$

This result is classical; normalization factors for Hausdorff measures may differ. In particular, the real interval has Hausdorff dimension $1/\alpha$ despite unchanged topological dimension one. The metric is not a Riemannian length metric: a uniform partition of the unit interval into $m$ pieces gives path sum $m^{1-\alpha}$, unbounded as $m\to\infty$. Indeed any continuous path connecting 0 and 1 must visit those partition levels in order, so it has infinite snowflake length. Snowflaking is therefore not a physical shortcut or a derivation of gravity. Rational tests for $\alpha=1/2$ and $m=4^k$ verify specific discrete comparisons, not the Hausdorff theorem itself.

# 3. Convergent distances with unbounded curvature

On $\mathbb R^2$ define

$$u_n(x)=\sum_{k=1}^{n}2^{-k}\cos(2\pi 2^k x),\qquad
g_n=e^{2u_n(x)}(dx^2+dy^2).$$

The sum converges uniformly by the geometric bound $|u_n|\le1$. Therefore $e^{-1}d_E\le d_{g_n}\le e\,d_E$. The distance between $(0,0)$ and $(1,0)$ is exactly $\int_0^1 e^{u_n(x)}dx$: any path has length at least the absolute change of the antiderivative of $e^{u_n(x)}$, and the straight horizontal segment attains it. Uniform convergence implies convergence of the integral.

In two dimensions the Gaussian curvature is $K_n=-e^{-2u_n}\Delta u_n$. At zero,

$$K_n(0)=(2\pi)^2e^{-2u_n(0)}(2^{n+1}-2)
\xrightarrow[n\to\infty]{}+\infty.$$

Here $\sum_{k=1}^n2^k=2^{n+1}-2$ and $e^{-2u_n(0)}\ge e^{-2}>0$. Thus bounded distortion and even uniform coefficient convergence do not ensure bounded curvature. A pointwise divergence is not a curvature singularity theorem for a solution of general relativity.

The archived midpoint-quadrature illustration reports the following endpoint distances and exact-formula curvature values rounded to six decimals:

- $n=1$: distance 1.063483, curvature 29.046596.
- $n=2$: distance 1.088207, curvature 52.852954.
- $n=4$: distance 1.095286, curvature 181.626343.
- $n=6$: distance 1.095642, curvature 694.565201.
- $n=8$: distance 1.095663, curvature 2746.210825.

The analytic proof establishes curvature divergence, while the reported integrals are numerical approximations, not rigorous interval enclosures. 

# 4. Singular collapse

Let $X,Y$ be compact metric spaces and equip $X\times Y$ with $d_\varepsilon=d_X+\varepsilon d_Y$ on pairs. The relation sending $(x,y)$ to $x$ has distortion at most $\varepsilon\operatorname{diam}(Y)$. The correspondence characterization of Gromov–Hausdorff distance gives $d_{GH}(X\times Y,X)\le\varepsilon\operatorname{diam}(Y)/2$. For every positive $\varepsilon$, product topology is unchanged, but the zero-size limit identifies the fibers. For a Riemannian product with circle fiber of radius $\varepsilon$, the square-root product metric differs from the base distance by at most $\pi\varepsilon$, giving the corresponding bound $\pi\varepsilon/2$.

For a circle base and circle fiber, the family consists of tori while the limit is a circle. The nondegenerate distortion hypotheses of Section 1 fail because the lower bound collapses to zero. This is a concrete distinction between finite-scale effective behavior and change of dimension in a singular limit. It is not evidence that mass creates an additional coordinate.

# 5. Research program

The central question is now sharpened: quantify what recursive changes are possible in a fixed topological manifold while controlling its distortion, curvature, volume and causal structure. A next milestone is to study sufficient regularity beyond coefficient convergence (e.g. controlled derivatives), identify when a limiting geometry is a length space, and specify the dynamics and energy conditions before considering Lorentzian metrics. The example in Section 3 falsifies an unconditional conjecture that uniform metric convergence bounds pointwise curvature. The bi-Lipschitz theorem falsifies the more specific claim that bounded distortion alone can change Hausdorff dimension. A successful model of scale-dependent dimensions must define which dimension and which limit are used.

# 6. Task and proof scope

Tasks SG-09, SG-10, SG-11, RS-02, RS-03, RS-06, RS-09 (7 tasks) supply the ingredients. Nine restricted Lean declarations in four modules support summable-product-style finite bounds, order inequalities and collapse algebra; seven archived finite tests belong to this group. Full metric completion, Hausdorff covering measures, Gromov–Hausdorff convergence and smooth curvature are explained on paper, not claimed to be Lean-certified by this packet.

# References

1. [Mathlib: Snowflaking](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Topology/MetricSpace/Snowflaking.html).
2. [Mathlib: Hausdorff dimension](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Topology/MetricSpace/HausdorffDimension.html).
3. [Metric geometry lecture notes, Section 3.3](https://staff.utia.cas.cz/swart/lecture_notes/Brown22_05_12.pdf).
4. M. Taylor, [Curvature appendix](https://mtaylor.web.unc.edu/wp-content/uploads/sites/16915/2018/04/appendc.pdf).

# Reproducibility and status

This manuscript is an AI-assisted, non-peer-reviewed research preprint by Ilakkuvaselvi Manoharan (ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)). ChatGPT assisted with drafting, calculations, code, and verification; AI is not an author. The research question, interpretation and dissemination are attributable to the named author. The literature and mathematical arguments should receive independent expert review. No gravitational, astrophysical or quantum-gravity discovery is asserted.

The public, version-pinned [Phase I source](https://github.com/ilakkmanoharan/lemmalib/tree/e4633c97fc4b21fa8dbced360d0abc274022254c/research/spacetime-geometry-20261224) and [Phase II source](https://github.com/ilakkmanoharan/lemmalib/tree/e4633c97fc4b21fa8dbced360d0abc274022254c/research/recursive-spacetime-20261224) contain original task reviews, code and certificates. The source packet comprises 26 tasks. Phase I was merged; Phase II PRs were drafts in the research repository. This distinction is independent of the public archive. A previous CI audit reported 26 restricted Lean declarations, no sorryAx or custom axioms; the present manuscript preparation verified the 58 archival Git blobs and reran all 40 numerical and regression tests. The continuous arguments in these papers are mathematical derivations, not fully Lean-formalized theorems. Finite checks are not proofs of asymptotic behavior.

Manuscript text: CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Source code and third-party materials retain their respective licenses. Version 1, 24 December 2026.
