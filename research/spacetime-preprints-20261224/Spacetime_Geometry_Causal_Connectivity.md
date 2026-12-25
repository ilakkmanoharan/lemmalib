---
title: "Spatial geometry, causal accessibility, and observational degeneracy"
subtitle: "A scoped analysis of spacetime wrinkles and bridges | Research preprint I"
author: "Ilakkuvaselvi Manoharan"
date: "24 December 2026"
geometry: margin=0.95in
fontsize: 11pt
colorlinks: true
---


# Abstract

A cloth embedding is a useful analogy for gravity only if projected distance, intrinsic spatial length, Lorentzian causality and embedding coordinates are distinguished. We organize a series of reproducible reductions connecting metric distortion, black-hole horizons, wormhole throat conditions, cosmological distance and gravitational-lensing degeneracy. The main result is a collection of explicit comparisons and counterexamples: a fold may preserve intrinsic distances; a spatial bridge does not imply causal traversability; conformal rescaling preserves null cones; and lens image geometry alone does not identify a mass profile. A finite graph model illustrates the distinction between weighted distance and directed accessibility. These are primarily established geometric facts and restricted computational certificates assembled to guide a research program, not a new theory of gravity.

**Keywords:** intrinsic metric; Schwarzschild; Einstein–Rosen bridge; causal connectivity; cosmological distances; gravitational lensing.

# 1. Geometric distinctions

Let a curve in Euclidean space have endpoints $p,q$, and let $P$ be an orthogonal projection. For a rectifiable curve $\gamma$, $\|Pp-Pq\|\leq L(\gamma)$ follows from the triangle inequality and the fact that $P$ is a contraction. The intrinsic distance of an embedded surface is instead the infimum of lengths of curves constrained to the surface. An isometric bending changes the embedding without changing the induced metric. Thus proximity in a picture does not imply proximity within spacetime.

For the graph $y=A\sin(2\pi x/\lambda)$ on $0\le x\le D$, put $a=2\pi A/\lambda$. Its arc length is

$$L=\int_0^D\sqrt{1+a^2\cos^2(2\pi x/\lambda)}\,dx,$$

and $D\le L\le D\sqrt{1+a^2}$. If $D$ is an integer multiple of the period, Taylor's theorem gives $1+a^2/4-3a^4/64\le L/D\le1+a^2/4$. Indeed $1+x/2-x^2/8\le\sqrt{1+x}\le1+x/2$ for $x\ge0$, and the averaged powers of cosine are $1/2$ and $3/8$. These are properties of a prescribed spatial model, not Einstein's field equations.

For Riemannian metrics $h,k$ on the same manifold, if $\alpha^2 h\le k\le\beta^2 h$ as quadratic forms with $0<\alpha\le\beta$, integration along curves and infimization over the same curve family give $\alpha d_h\le d_k\le\beta d_h$. A finite weighted graph analog subdivides edges with total weight preserved; every original path has a corresponding refined path of the same length, and subdivision alone creates no shortcut. Adding a cross-link can reduce distance. Uniform edge weight ratios give the analogous distortion bound when the combinatorial graph is unchanged.

# 2. Schwarzschild geometry and causal accessibility

With $G=c=1$, the Schwarzschild exterior has metric

$$g=-f(r)dt^2+f(r)^{-1}dr^2+r^2d\Omega^2,\quad f(r)=1-2M/r.$$

For $M>0$, the lapse factor changes sign at $r_s=2M$. In ingoing Eddington–Finkelstein coordinates the radial block is $-f\,dv^2+2\,dv\,dr$, with determinant $-1$ even at $r_s$. Outgoing radial null curves satisfy $dr/dv=f/2$. The local equation illustrates cone tipping; the global event horizon is defined by causal reachability of future null infinity, not by a coordinate sign alone.

The equatorial constant-time spatial exterior can be embedded in Euclidean three-space with $dz/dr=\sqrt{r_s/(r-r_s)}$, hence $z=\pm2\sqrt{r_s(r-r_s)}$. Inverting gives $r=r_s+z^2/(4r_s)$. The resulting two-sheeted diagram is a spatial visualization. The extra embedding coordinate is not a new physical dimension.

In the maximally extended Schwarzschild spacetime, Kruskal coordinates have radial metric $-C(r)dU\,dV$, with $C>0$. A future-directed causal tangent has $U'V'\ge0$ and $U'+V'>0$ in the chosen time orientation. Consequently both derivatives are nonnegative; a future causal curve cannot join exterior I ($U<0,V>0$) to exterior III ($U>0,V<0$), nor vice versa. The bridge in a spatial slice is therefore not a traversable wormhole. This uses the specified extension and time orientation; it is not a universal theorem for every bridge-shaped diagram.

For a positive smooth conformal factor $\Omega$, $\tilde g=\Omega^2g$ has the same timelike, null and spacelike tangent types. With compatible time orientation, the same causal curves are available. Event-horizon equivalence additionally needs compatible global causal completion. A graph version of accessibility uses directed paths to a designated boundary: adding directed edges enlarges the reverse-reachable set, whereas changing positive edge weights alone leaves it unchanged. This is a finite combinatorial analogue only.

# 3. Traversability and energy conditions

A contrasting static toy geometry is

$$ds^2=-dt^2+dl^2+(l^2+a^2)d\Omega^2,\quad a>0.$$

Radial null curves satisfy $dl/dt=\pm1$ and can pass through $l=0$ in either direction. For the radial null vector $k=\partial_t+\partial_l$, Einstein's equation without a cosmological contribution to the null contraction gives $T(k,k)=-a^2/(4\pi r^4)$, with $r=\sqrt{l^2+a^2}$. It violates the null energy condition. More generally consider $ds^2=-e^{2\Phi(l)}dt^2+dl^2+r(l)^2d\Omega^2$ with smooth finite $\Phi$ and positive $r$. For $k=e^{-\Phi}\partial_t+\partial_l$, the warped-product curvature gives

$$\operatorname{Ric}(k,k)=2(\Phi'r'-r'')/r.$$

At a smooth throat $r'=0$, $r''>0$, this contraction is strictly negative. These assumptions matter: the result is not a classification of all wormholes, and no physical source supporting such geometry is proposed. 

# 4. Observable distance and inverse problems

For spatially flat FLRW with scale factor $a(t)$ and fixed comoving separation $\chi$, the proper distance on a cosmic-time slice is $D=a\chi$, and $\dot D=HD$. Radial null propagation gives $d\chi/dt=\pm c/a(t)$. Angular-diameter distance is $D_A=a(t_{\mathrm{em}})\chi$ for this simple geometry, whereas luminosity distance satisfies $D_L=(1+z)^2D_A$ under distance reciprocity and photon conservation. One cannot equate these observables to one cloth-surface length.

The single-plane mass-sheet transformation is a counterexample to unique lens reconstruction from image geometry. With scaled potential $\psi_s=s\psi+(1-s)|\theta|^2/2$ and source position $\beta_s=s\beta$, the Fermat potential $\phi=|\theta-\beta|^2/2-\psi(\theta)$ becomes

$$\phi_s=s\phi+\tfrac12s(s-1)|\beta|^2.$$

For $s>0$ stationary image locations persist and Fermat differences scale by $s$. Time delays can remain invariant when the unknown time-delay distance compensates by $1/s$. Independent lens information, cosmological distances and model priors are necessary. The archived exact rational fixtures verify the algebra; they do not fit actual astronomical data.

# 5. Conclusions and research hypotheses

The cloth analogy suggests two distinct questions: whether recursive metrics change geodesic lengths under an explicit distance convention, and whether causal reachability changes under an explicit Lorentzian model. The examples show why neither implies a new topological dimension. A proposed next experiment compares smooth recursive metrics against fixed-topology controls with a specified stress-energy model, ray tracing and independent observable calibration. A physical claim would be falsified by inconsistency with Einstein's equations, violated model assumptions or a failure to break observational degeneracy. No wormhole or black-hole formation mechanism is demonstrated.

# 6. Task and proof scope

This paper incorporates SG-01–08, SG-13–15 and RS-01, RS-07, RS-08, RS-10: 15 tasks. Seventeen restricted Lean declarations across seven modules support algebraic and order-theoretic reductions (projection, metric bounds, signs, coordinates, causal signs and conformal factors). Twenty-three of the archived finite tests belong to this group. The continuum geometry, causal completion, lens physics and Einstein-equation interpretation are not certified by those declarations.

# References

1. D. Tong, *General Relativity*, [Section 6: Black Holes](https://www.damtp.cam.ac.uk/user/tong/gr/grhtml/S6.html).
2. M. S. Morris and K. S. Thorne (1988), Wormholes in spacetime and their use for interstellar travel, *American Journal of Physics* 56, 395–412. [DOI](https://doi.org/10.1119/1.15620).
3. P. Schneider and D. Sluse (2013), Mass-sheet degeneracy, power-law models and external convergence: impact on the determination of the Hubble constant from gravitational lensing. [arXiv:1306.0901](https://arxiv.org/abs/1306.0901).
4. P. Schneider (2014), Can one determine cosmological parameters from multi-plane strong lens systems? [arXiv:1409.0015](https://arxiv.org/abs/1409.0015).
5. NYU, [General Relativity lecture 23](https://cosmo.nyu.edu/yacine/teaching/GR_2018/lectures/lecture23.pdf).

# Reproducibility and status

This manuscript is an AI-assisted, non-peer-reviewed research preprint by Ilakkuvaselvi Manoharan (ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)). ChatGPT assisted with drafting, calculations, code, and verification; AI is not an author. The research question, interpretation and dissemination are attributable to the named author. The literature and mathematical arguments should receive independent expert review. No gravitational, astrophysical or quantum-gravity discovery is asserted.

The public, version-pinned [Phase I source](https://github.com/ilakkmanoharan/lemmalib/tree/e4633c97fc4b21fa8dbced360d0abc274022254c/research/spacetime-geometry-20261224) and [Phase II source](https://github.com/ilakkmanoharan/lemmalib/tree/e4633c97fc4b21fa8dbced360d0abc274022254c/research/recursive-spacetime-20261224) contain original task reviews, code and certificates. The source packet comprises 26 tasks. Phase I was merged; Phase II PRs were drafts in the research repository. This distinction is independent of the public archive. A previous CI audit reported 26 restricted Lean declarations, no sorryAx or custom axioms; the present manuscript preparation verified the 58 archival Git blobs and reran all 40 numerical and regression tests. The continuous arguments in these papers are mathematical derivations, not fully Lean-formalized theorems. Finite checks are not proofs of asymptotic behavior.

Manuscript text: CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Source code and third-party materials retain their respective licenses. Version 1, 24 December 2026.
