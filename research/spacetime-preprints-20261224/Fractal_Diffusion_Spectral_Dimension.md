---
title: "Finite-scale spectral dimension in compactified lattices and recursive gasket graphs"
subtitle: "Controlled numerical experiments | Research preprint III"
author: "Ilakkuvaselvi Manoharan"
date: "24 December 2026"
geometry: margin=0.95in
fontsize: 11pt
colorlinks: true
---


# Abstract

Effective spectral dimension is an operational exponent extracted from diffusion return probabilities; it need not equal topological or Hausdorff dimension. We study two controlled finite models: a periodic rectangular lattice with one short direction, and recursively generated Sierpiński-gasket graphs. Fourier eigenvalues yield a continuous-time heat-trace calculation on rectangular lattices. Integer matrix powers give exact discrete-time return traces on gasket graphs before slope estimation. Results are compared with nearly size-matched square controls and multiple resolutions. They illustrate finite-scale dimensional crossovers, finite-size saturation and the importance of declared time windows. No continuum limit, quantum-gravity prediction or astrophysical signal is established.

**Keywords:** spectral dimension; heat trace; random walk; Sierpiński gasket; compactification; finite-size scaling.

# 1. Operational definition and cautions

For finite symmetric nonnegative Laplacian eigenvalues $\lambda_j$, use normalized heat trace $P(t)=N^{-1}\sum_j e^{-t\lambda_j}$. Define

$$d_s(t)=-2\frac{d\log P(t)}{d\log t}
=2t\frac{\sum_j\lambda_j e^{-t\lambda_j}}{\sum_j e^{-t\lambda_j}}.$$

For a connected finite model a zero eigenvalue dominates as $t\to\infty$, so $d_s(t)\to0$. Hence a plateau at intermediate scales is not a proof of a continuum spectral dimension. A power-law slope in a chosen window depends on time calibration, discretization, generator and measure. Hausdorff dimension is a diameter-cover exponent; a local volume-growth exponent is the logarithmic slope of the mass of a metric ball. A finite discrete metric has Hausdorff dimension zero even when its finite-scale volume or diffusion slopes are nonzero. These distinctions are essential when comparing models.

# 2. Compact periodic lattice

Use the graph $C_n\times C_m$, the Cartesian product of periodic cycles with coordinate sizes $L,W$. A spacing-aware finite-difference Laplacian has eigenvalues

$$\lambda_{pq}=4(n/L)^2\sin^2(\pi p/n)
 +4(m/W)^2\sin^2(\pi q/m).$$

The narrow width suppresses nonzero transverse modes sooner than longitudinal ones. At times between the transverse and longitudinal diffusion scales an approximately one-dimensional plateau is expected, while an equal-sided domain offers a two-dimensional control over suitable times. Both finite graphs are discrete; the terminology two-dimensional refers to intended geometric discretization, not graph topology as a finite metric space.

In the archived experiment $L=64$, $W=4$, compare $(n,m)=(128,16),(256,32),(512,64)$ with $64\times64$ physical square domains at matching longitudinal resolution. At $t=8$ the rectangle estimates are 1.003969, 1.000981 and 1.000245, while the square controls give 2.007938, 2.001961 and 2.000489. At late time $t=4096$, zero-mode saturation drives the estimate toward zero. Predeclared checks in the archived code use $t=4,8,16$, tolerances 0.03 and 0.06 for rectangle and square respectively. Eight seeded widths in $[3,5]$ test sensitivity to geometry rather than stochastic disorder.

These values are deterministic calculations of a specified spectrum, not empirical observations or statistical confidence intervals. Scaling the lattice resolution while holding geometry fixed helps separate discretization error from the geometry-induced crossover. The tests do not establish uniform convergence over all diffusion times.

# 3. Recursive gasket graphs

Start with a triangle. At each step, glue three copies at their corner vertices to form the next gasket. At level $n$, there are $(3^{n+1}+3)/2$ vertices and $3^{n+1}$ edges. Let $L$ be the unweighted combinatorial graph Laplacian and use the symmetric lazy walk $P=I-L/8$. Its entries are nonnegative and row sums are one. Since maximum degree is four, Gershgorin bounds $L$'s eigenvalues by eight; hence $P$ has nonnegative spectrum.

Writing $A=8I-L$, the normalized discrete return trace at integer time $t$ is

$$R(t)=\frac{\operatorname{tr}(A^t)}{N\,8^t}.$$

The archive computes $A^t$ using integer arithmetic, so these ratios are exact before converting logarithms to floating point. A two-time finite slope is

$$\widehat d_s(t_1,t_2)=-2\frac{\log R(t_2)-\log R(t_1)}{\log(t_2/t_1)}.$$

The initial triangle has eigenvalues $1,5/8,5/8$ for $P$, giving the check $R(t)=(1+2(5/8)^t)/3$. This normalization is important: different random walks may induce different time scales or return exponents.

# 4. Gasket controls and interpretation

For the three dyadic windows [4,8], [8,16] and [16,32], the following slope sequences are obtained (numbers rounded; the exact traces are reproducible from the source):

- Level 2: gasket 15 vertices, 1.180235, 1.045558, 0.913781; square 16 vertices, 1.798984, 0.906126, 0.112513.
- Level 3: gasket 42 vertices, 1.278151, 1.212866, 1.167644; square 36 vertices, 2.060852, 1.882730, 1.040364.
- Level 4: gasket 123 vertices, 1.323274, 1.295315, 1.293171; square 121 vertices, 2.065215, 2.032294, 1.997873.

The known continuum Sierpiński-gasket exponent $2\log 3/\log 5\approx1.3652$ is a reference, not a fitted or proven result here. The comparison is consistent with distinct finite-scale behavior; the finite small graphs give substantially different long-time slopes because of saturation. Matching vertex counts is an imperfect control, since connectivity, diameter, boundary conditions and spectral gap also differ. The code is designed for reproducible small cases rather than a high-resolution asymptotic estimate.

# 5. Falsifiable follow-up

A stronger numerical study should pre-register resolution, the time-rescaling law, return-trace normalization, windows away from saturation, and error estimates; compare alternative generators and controls matched for diameter and spectral gap; and test whether plateaus persist under further refinement. One must specify the measure and limiting diffusion to connect graph experiments to a continuum result. A proposed physical model would need a Lorentzian dynamics, observational mechanism and predictions distinguishable from conventional compactification or lensing. These examples show operational dimensional changes without proving that gravitational curvature changes the dimensions of physical spacetime.

# 6. Task and verification scope

SG-12, RS-04, RS-05 and RS-11 supply the experiments and controls, encompassing four tasks and ten finite tests. This paper contains no standalone Lean-certified spectral asymptotic result; the exact integer traces and deterministic regression checks are computational evidence. The 26 declarations in the larger project concern other restricted algebraic and order-theoretic reductions.

# References

1. J. Kigami, [Measurable Riemannian geometry on the Sierpiński gasket](https://www-an.acs.i.kyoto-u.ac.jp/~kigami/kmsg.pdf).
2. The reproducible spectral experiments and controls in the archived Phase I and II code cited below.

# Reproducibility and status

This manuscript is an AI-assisted, non-peer-reviewed research preprint by Ilakkuvaselvi Manoharan (ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)). ChatGPT assisted with drafting, calculations, code, and verification; AI is not an author. The research question, interpretation and dissemination are attributable to the named author. The literature and mathematical arguments should receive independent expert review. No gravitational, astrophysical or quantum-gravity discovery is asserted.

The public, version-pinned [Phase I source](https://github.com/ilakkmanoharan/lemmalib/tree/e4633c97fc4b21fa8dbced360d0abc274022254c/research/spacetime-geometry-20261224) and [Phase II source](https://github.com/ilakkmanoharan/lemmalib/tree/e4633c97fc4b21fa8dbced360d0abc274022254c/research/recursive-spacetime-20261224) contain original task reviews, code and certificates. The source packet comprises 26 tasks. Phase I was merged; Phase II PRs were drafts in the research repository. This distinction is independent of the public archive. A previous CI audit reported 26 restricted Lean declarations, no sorryAx or custom axioms; the present manuscript preparation verified the 58 archival Git blobs and reran all 40 numerical and regression tests. The continuous arguments in these papers are mathematical derivations, not fully Lean-formalized theorems. Finite checks are not proofs of asymptotic behavior.

Manuscript text: CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Source code and third-party materials retain their respective licenses. Version 1, 24 December 2026.
