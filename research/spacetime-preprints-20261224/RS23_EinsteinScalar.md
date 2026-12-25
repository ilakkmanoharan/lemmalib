# RS-23 — An exact Einstein–scalar recursive spacetime construction
Ilakkuvaselvi Manoharan, ORCID 0009-0008-8073-5416. AI-assisted research, independent review pending. Extends RS-13–22. This is an explicit family of **known-type Einstein–massless-scalar Bianchi I/Kasner solutions**, assembled into a recursive parameter sequence. It is not claimed as a novel Einstein solution or proof of an observationally identifiable recursive law. For the general scalar-Kasner solution see https://arxiv.org/abs/2205.10930, eqs. 2.24–2.31. Lean candidate and exact audit: https://github.com/ilakkmanoharan/mathlib4/pull/11.

## 1. Precise existence statement and model
Work on M=(0,∞)×T³ with fixed unit-period angular coordinates x_i, signature (-,+,+,+), c=1, Λ=0, κ=8πG>0; choose positive reference time t₀ and positive fixed spatial circumferences L_i at t₀. Normalize t₀=1 in calculations (all powers should be of t/t₀). Use the same minimally coupled canonical massless scalar theory at every stage:
    G_ab=κ T_ab,
    T_ab=∂_aφ∂_bφ - (1/2)g_ab g^{cd}∂_cφ∂_dφ,
    □_g φ=0.
No matter model is selected after the fact by defining T=G/κ.

Define s∞=1/6, s₀=1/4, and s_(n+1)=s∞+(s_n-s∞)/2, equivalently s_n=1/6+(1/12)2^(-n). Let
    p_{1,n}=1/3+s_n, p_{2,n}=1/3-s_n, p_{3,n}=1/3;
    A_n=√((2/3-2s_n²)/κ);
    a_{i,n}(t)=L_i(t/t₀)^{p_{i,n}};
    g_n=-dt²+Σ_i a_{i,n}(t)² dx_i²;
    φ_n=A_n log(t/t₀).
Then every n and the limit satisfy
    Σ_i p_i=1, Σ_i p_i²+κ A²=1.
All p_i are strictly between 0 and 1, A²>0. The space is a smooth nondegenerate 4-dimensional Lorentzian manifold at every stage on t>0. The limit is the same family at s∞. The recursion index is not cosmic time and the construction is not a fractal solution of the Einstein equations. It enumerates consistent exact initial data. The numerical anisotropy and torus sizes are deliberately illustrative, not fit to the real universe.

## 2. Exact Einstein and scalar equations
For diagonal Bianchi I, H_i=a_i'/a_i=p_i/t. With the convention R^a_{bcd}=∂_cΓ^a_{db}-∂_dΓ^a_{cb}+Γ^a_{cℓ}Γ^ℓ_{db}-Γ^a_{dℓ}Γ^ℓ_{cb}, the only nonzero connection components (up to lower-index symmetry) are Γ⁰_ii=a_i a_i' and Γⁱ_0i=H_i. Therefore
    R_00= -Σ_i(H_i'+H_i²)=(Σp_i-Σp_i²)/t²=κA²/t²;
    R_ii/g_ii=H_i'+H_iΣ_j H_j=p_i(Σ_j p_j-1)/t²=0;
    R_ab=0 for a≠b;
    R=-κA²/t².
Since ∂_0φ=A/t and ∂_iφ=0, R_ab=κ ∂_aφ∂_bφ exactly, equivalent to the original Einstein equations in dimension four. The massless scalar equation is □φ=−(φ''+ΣH_i φ')=−(−A/t²+A/t²)=0. In orthonormal components ρ=p=A²/(2t²), so NEC, WEC, DEC (saturated pressure bound), and SEC all hold (ρ≥0, ρ+p≥0, ρ+3p≥0). For any null k, T(k,k)=(k·dφ)²≥0. Energy conservation follows from the scalar equation; there is no adjustable stress tensor.

This is an exact solution at every refinement and at the limit. It is not merely compatible to first order. Lean verifies the exponent/amplitude constraint, the diagonal Ricci residual, scalar derivative(s) and wave residual, and energy inequalities. The actual Christoffel/Riemann/Ricci computation is independently carried out symbolically from g with all 16 trace-reversed residuals, all 16 unreduced Einstein residuals, and scalar wave equation tested exactly by SymPy; that symbolic audit is not a kernel-verified tensor construction.

## 3. Controlled distortion and curvature convergence
On any positive-time compact slab [a,b]⊂(0,∞), define B=max(|log(a/t₀)|,|log(b/t₀)|), ε_n=(1/12)2^(-n). The adjacent anisotropy decrease is ε_n/2 and the sum of all remaining decreases is exactly ε_n. Hence
    exp(-Bε_n) ≤ a_{i,n}(t)/a_{i,∞}(t) ≤ exp(Bε_n),
    exp(-2Bε_n) h∞(v,v) ≤ h_n(v,v) ≤ exp(2Bε_n) h∞(v,v)
for h_n the positive auxiliary metric dt²+Σ a_i,n² dx_i² (or for each induced spatial metric). Length integration and infima on the fixed slab yield the comparable length metric bounds as in RS-17. The same estimate on spatial geodesic distances d_{n,t} holds uniformly for t on the slab. In particular |d_{n,t}-d_{∞,t}|≤(exp(Bε_n)-1)d_{∞,t}; since T³ is compact and slab coefficients bounded, convergence is uniform. For Lorentzian tensors we bound a norm, NOT a multiplicative Lorentzian distance:
    |(g_n-g∞)(v,v)|≤(exp(2Bε_n)-1)h∞(v,v).
The metric ratio statement cannot be applied as an ordering of signed Lorentzian quadratic forms, nor a uniform comparison of proper times on nearly null curves. Since coefficient functions, scalar amplitude and all finite derivatives depend smoothly on s and positive t, convergence is C^k on each slab for every finite k (and hence C∞ in the compact-open sense). Each p_i∈[0,1]; orthonormal Riemann components R_0i0i=−p_i(p_i−1)/t² and R_ijij=p_ip_j/t² are uniformly bounded by 1/a². More precisely
    K=R_abcd R^abcd=4/t⁴ [Σ_i p_i²(p_i−1)² + Σ_{i<j}p_i²p_j²]
      =4(81s⁴−18s²+5)/(27t⁴).
Thus curvature is controlled and convergent on any slab but diverges at t→0; this is not a geodesically complete singularity-free construction.

The expansion scalar θ=ΣH_i=1/t, shear scalar σ²=(1/2)Σ(H_i−θ/3)²=s²/t², and scalar curvature R=−(2/3−2s²)/t². At fixed θ (not arbitrary coordinate time), s_n differs from s∞ in genuine curvature/shear invariants. This is not a mere coordinate rescaling of a single metric.

## 4. Causality
Time orientation is increasing cosmic t. g^{-1}(dt,dt)=−1, a global temporal function, so no closed causal curves. For any future causal curve parametrized by t, Σ a_i²(dx_i/dt)²≤1. On a relatively compact positive-time slab coefficients have a positive minimum, so spatial speeds are uniformly bounded in a fixed complete flat torus reference metric. If an inextendible causal curve had a finite endpoint t*=t_min>0 or t_max<∞, it would have a spatial limit and admit extension by a vertical timelike segment; contradiction. Thus each t slice is Cauchy and all metrics are globally hyperbolic. The same argument applies to the limit. This preserves stable causality and global hyperbolicity, not equality of causal cones. If a vector has strict timelike margin S≤ατ² where S is limit spatial energy, 0≤α<1, the perturbation remains timelike when exp(2Bε_n)α<1. Any fixed uniformly strict timelike curve on a slab survives sufficiently late stages. In general anisotropic cones vary; no blanket invariance of J± is claimed. Each directional ∫^∞dt/a_i(t) diverges (p_i<1), and using the maximum scale factor gives an explicit future-directed route between any comoving spatial locations in sufficiently long future time. No black hole or wormhole is constructed; the spacetime exhibits a past cosmological singularity.

## 5. Scale-dependent spatial diffusion, not Lorentzian heat flow
At cosmic time t the induced flat rectangular torus has proper lengths a_i(t); its Laplace eigenvalues are Σ_i(2πk_i/a_i)², k∈Z³. For Euclidean spatial diffusion time τ>0, trace P=Π_i Θ(z_i), z_i=4π²τ/a_i², Θ(z)=Σ_{k∈Z} exp(−z k²). The spectral dimension is
    d_s(τ;t)=Σ_i F(z_i), F(z)=2zΣ_k k²exp(−zk²)/Θ(z).
Each F(z)→1 as z↓0 and F(z)→0 as z→∞, by the Gaussian Riemann sum and dominated-convergence moment arguments in RS-16/19. The exact Poisson formula Θ(z)=√(π/z)Θ(π²/z) also gives F(z)=1−F(π²/z) by differentiation. For widely separated circumferences L1≫L2≫L3, the plateaus are 3,2,1,0 in the asymptotic joint regimes (all lengths are finite, so middle plateaus are approximate, not exact for fixed scale ratios). The last plateau arises from the compact zero mode. At fixed t and τ>0 the positive lengths converge, and termwise dominated convergence for trace and moment gives spectral convergence. The spatial Hausdorff and topological dimension remain 3 and the spacetime topological dimension 4.

The numerical audit uses L=(1,0.01,0.0001) at t=t₀ and prints d_s(1e−12)≈3, d_s(1e−7)≈2, d_s(0.001)≈1, d_s(1)≈0. This is a synthetic spatial diffusion experiment; the physical Lorentzian wave operator is hyperbolic, not a positive heat operator, so no physical running 4D quantum spectral dimension follows. Lean verifies infinite-series Poisson inversion/product and the sum of conditional component limits; identifying the geometric Laplacian eigenbasis and differentiating/estimating its infinite spectral series remain analytical.

## 6. Observable and falsification protocol
The three translational Killing fields imply conserved photon momenta P_i=a_i² dx_i/dλ for a null ray. For a comoving observer U=∂t, energy E=dt/dλ=√Σ P_i²/a_i². For principal axis i, with the same emission and observation cosmic times, E_e/E_o=a_i(t_o)/a_i(t_e)=(t_o/t_e)^{p_i}; sources must be appropriately located so that such rays exist. Thus
    log[(1+z₁)/(1+z₂)]=2s log(t_o/t_e).
This ratio is not 1 for s>0, t_o>t_e, unlike the isotropic s=0 family. It identifies s when the emission/observation time ratio and axes are independently fixed. At R=t_o/t_e=2, n=0 ratio=1.41421356, n→∞ ratio=2^(1/3)=1.25992105. The synthetic audit checks convergence and the metric error, not the actual universe. See anisotropic redshift derivation (equations 30–33) https://www.mdpi.com/2218-1997/12/8/232; observational topology constraints https://arxiv.org/abs/1502.01593. Real data might severely constrain these particular sizes and anisotropy; a likelihood must model standard source populations, peculiar velocities, observer orientation, cosmological constant/other matter, selection, and cosmic topology rather than directly transplant this early-universe stiff model to late-time observations. CMB matched-circle searches can constrain compact topology, but are not unique to recurrence.

Falsification target: compare directional redshift at calibrated emission time and observer orientation, or directional expansion/shear and topology, against an independently fitted isotropic comparator in an appropriate epoch. Reject s>0 if confidence intervals constrain s below the predicted value; no actual observations used here. Null geodesic redshift and metric-curvature invariants supply distinguishable predictions **against isotropic comparison models**, not uniquely against all nonrecursive solutions.

## 7. Fundamental identifiability obstruction
The exact limiting metric and matter field are themselves ordinary scalar-Kasner solutions with parameter s∞; a nonrecursive construction can specify them immediately. An observable F(g∞,φ∞) cannot distinguish two histories with the same final state. If F is continuous and one compares limiting observations, the two predictions also agree. A refinement index is not physical time. Therefore the strengthened requirement that observations uniquely determine the recursive generation mechanism cannot hold for this family without additional physical structure (e.g. dynamical scale-dependent effective action, extra state/history variables, or measurable finite-refinement effects governed by an independent law).

This proves existence of a carefully scoped model satisfying controlled distortion/curvature, specified Einstein–matter equations, causal/energy conditions, spatial effective spectral scales, and falsifiable anisotropic observables relative to an isotropic baseline. It does NOT prove unique observational identification of recursion, a quantum spacetime law, or viability in the observed universe. Full tensor and global causality formalization in Lean, continuum spectral-series formalization and independent data fitting remain open. The parameter family and existing exact scalar-Kasner solutions are classical, not a new discovered solution class.
