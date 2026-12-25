# RS-13–16 — Recursive Riemannian distortion, dimension and heat-trace limits

Research program: Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416). AI-assisted derivation and Lean formalization; independent review pending. Companion preprints: https://doi.org/10.5281/zenodo.25619461 and https://doi.org/10.5281/zenodo.25619486. Code and exact verification: https://github.com/ilakkmanoharan/mathlib4/pull/11.

## RS-13: From tensors to vanishing relative distance distortion

Let M be a connected smooth manifold with positive definite Riemannian tensors g_n. Fix one class of piecewise smooth curves connecting each pair x,y. Assume, uniformly for every point and tangent vector v,

    exp(-2ε_n) g_n(v,v) ≤ g_(n+1)(v,v) ≤ exp(2ε_n) g_n(v,v),
    ε_n ≥ 0, T = Σ_{n≥0} ε_n < ∞.

Set A_n = Σ_{k<n} ε_k, r_n = T-A_n. Taking square roots gives both speed bounds with factor exp(ε_n). Integrating over the same curve yields both length bounds, and infimizing over the nonempty path family yields

    exp(-ε_n) d_n(x,y) ≤ d_(n+1)(x,y) ≤ exp(ε_n) d_n(x,y).

Multiplication and cancellation of the exponents then gives, for m≥n,

    exp(-(A_m-A_n)) d_n ≤ d_m ≤ exp(A_m-A_n) d_n.

In particular exp(-T)d_0≤d_n≤exp(T)d_0. The tail satisfies

    |d_m-d_n| ≤ (exp(r_n)-1) max(d_n,d_m)
              ≤ exp(T)(exp(r_n)-1)d_0.

The final bound is not sharp (one can bound by (exp(r_n)-1)d_n directly), but is uniform in m≥n and tends to zero relative to d_0. Real completeness gives d_∞ pairwise; passing inequalities to the limit proves positivity, symmetry, zero diagonal, and triangle inequality. The tensor assumptions can be checked directly from g_n; they do not require a priori distance convergence. Lean bridge: speed_of_quadratic_bound, curve_length_bound, path_infimum_bound, cumulative_ratio, recursive_metric_limit. The three bridge lemmas use scalar speeds, Bochner integrals of integrable real functions, and infima over nonempty path families, rather than bundled smooth manifold data. The analytic text identifies them with Riemannian curves.

## RS-14: Uniform convergence and dimension stability

On a set B of reference diameter D, the supremum pairwise error is at most

    D exp(T)(exp(r_n)-1) → 0.

For an explicit rate, if ε_k≤Cρ^k with 0<ρ<1 then r_n≤Cρ^n/(1-ρ), and exp(r_n)-1≤exp(T)r_n, giving O(ρ^n) relative error. If d_0 is defined by a smooth Riemannian metric, its Hausdorff dimension equals the manifold dimension m. The identity between (M,d_0) and (M,d_∞) is bi-Lipschitz by the two-sided bound; Hausdorff dimension of **every subset** is preserved. The topology is preserved as well. Uniform convergence here is of pairwise distances on d_0-bounded sets, not convergence of curvature, derivatives or geodesic minimizers.

Example showing why curvature must remain separate: on the flat two-dimensional torus with coordinates of period 2π, set g_n=exp(2u_n)g_0 with u_n(x)=2^(-n)sin(2^(2n)x). The successive conformal changes are bounded by 2^(-n)+2^(-n-1), hence summable, but Gaussian curvature K_n=-exp(-2u_n)Δu_n can grow like 2^(3n). Thus the hypotheses permit unbounded curvature while distances and Hausdorff dimension remain stable. This example is analytical, not an Einstein-equation solution.

Lean: uniform_on_bounded_pairs, hausdorff_stability (uses Mathlib's Lipschitz/antilipschitz Hausdorff dimension theorems). Its metric-space statement applies to the identity between separately instantiated metric spaces; it is not a new intrinsic manifold dimension theorem.

## RS-15: Singular collapse

The collapse theorem's necessary condition is failure of a uniform positive lower comparison factor. Failure alone is not sufficient: a sequence need not converge, or it may converge without identifying any points. A sufficient condition for fiber collapse is the explicit product family

    d_w((x,u),(y,v))=d_X(x,y)+w d_Y(u,v), w>0, w→0.

Every positive w gives a metric by the triangle inequality and positivity of the factors. The pointwise limit is the pseudometric d_X(x,y); its zero relation is exactly equality of first coordinate. The quotient is isometric to X (assuming Y nonempty). On bounded Y the projection distortion is at most w diam(Y), giving GH convergence for compact X,Y. In a Riemannian product with tensor g_X⊕w²g_Y the distance is instead sqrt(d_X²+w²d_Y²); analogous comparison and collapse follow from max≤sqrt≤sum. For Euclidean X=Y=ℝ, positive weights give metrics bi-Lipschitz to the usual plane, dimension 2; the zero-distance quotient is a line, dimension 1. Thus the underlying product carrier is unchanged for positive w, but the collapsed quotient changes topology and dimension. This is a singular limit, not a smooth creation/destruction of dimensions. Lean: weighted_fiber_zero, weighted_fiber_limit, collapsed_fiber_iff, plane_line_dimension_drop (standard normed plane and line). GH and Riemannian product identification are analytic, not kernel checked here.

More generally, if d_n converges to a pseudometric d*, define x~y iff d*(x,y)=0. Triangle and symmetry imply an equivalence relation and well-defined quotient metric. Uniform convergence on compact sets plus collapse of fiber diameters and uniform control of transverse distances provides a natural route to GH comparison. Lack of a lower bound alone is not an identity criterion.

## RS-16: Scale-dependent spectral dimension without dimension collapse

For positive heat trace P(t), define d_s(t)=-2t (d/dt)log P(t)=-2t P'(t)/P(t), t>0. For a finite graph or matrix with nonnegative eigenvalues λ_i and a nonempty zero eigenspace,

    P(t) = Σ_i exp(-tλ_i)
    d_s(t)=2t Σ_i λ_i exp(-tλ_i)/Σ_i exp(-tλ_i).

A normalized trace differs by a constant, which cancels. A two-mode model λ=0,1 has

    d_s(t)=2t exp(-t)/(1+exp(-t)).

It is positive for t>0 and tends to zero at both t↓0 and t→∞, proving scale dependence on a single fixed finite graph (e.g., the two-vertex graph with edge weight 1/2). Lean: two_mode_log_slope, two_mode_positive, two_mode_zero_scale, two_mode_long_scale. This does not verify a continuum spectral dimension or gravity model.

For a continuum example, take a flat rectangular torus with circle circumferences L and l, L≫l. Its heat trace factors into θ(a)θ(b), where θ(z)=Σ_{k∈ℤ}exp(-zk²), a=4π²t/L² and b=4π²t/l². The spectral dimension equals F(a)+F(b), with F(z)=2z Σ k² exp(-zk²)/Σ exp(-zk²). The Gaussian Riemann sum gives √z θ(z)→√π and z^(3/2)Σ k² exp(-zk²)→√π/2 as z↓0, so F→1; at z→∞ the denominator is ≥1 and the numerator vanishes by dominated convergence (for z≥1, z k² exp(-zk²)≤constant·exp(-k²/2), for k≠0). Thus:
- t≪l²: both circle modes active and d_s approaches 2.
- l²≪t≪L²: short circle freezes out and d_s approaches 1, in the joint scale separation limit b→∞, a→0.
- L²≪t: compact zero mode dominates and d_s approaches 0.

The torus remains a smooth two-dimensional manifold throughout. The spectral plateau is an effective diffusion scale, not a topological dimension change. On a finite graph there is no universal t↓0 continuum plateau. For a sequence of metrics g_n with changing measures/operators, distance convergence does not imply spectral convergence; require compatible measure and Dirichlet-form (e.g. Mosco) convergence plus trace/eigenvalue control. The infinite-series torus proof is written here analytically; its Laplacian eigenbasis, series differentiation and limits are a separate Lean objective.

## Explicit physical limitation and next obligations

Riemannian positive definite metrics model spatial/Euclidean geometry, not Lorentzian causal spacetime. Einstein field equations, energy conditions, event horizons, and causal connectivity require Lorentzian analysis. Curvature perturbations alone do not certify wormholes or additional physical dimensions. Next: bundle curve-length comparisons with the smooth Riemannian API; construct and compare quotient metrics and compact GH limits in Lean; formalize theta-series differentiation and asymptotic Gaussian integrals; then separately investigate Lorentzian causal structure and physically admissible source tensors.

Verification status is determined by the exact source SHA and Actions axiom audit, not by the presence of Lean source. No claim of publication acceptance or original discovery is made.
