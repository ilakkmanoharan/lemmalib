"""RS-23 reproducibility audit. Symbolic tensor calculation and
synthetic numerical experiments, not a Lean proof or real-data fit.
Run: python rs23_einstein_scalar_audit.py (SymPy >= 1.13).
"""
import itertools as it
import math
import sympy as sp

def symbolic_tensor_audit():
    t, kap, L1, L2, L3 = sp.symbols("t kappa L1 L2 L3", positive=True)
    s = sp.symbols("s", real=True)
    x = sp.symbols("x1 x2 x3", real=True)
    coords = (t, *x)
    p = (sp.Rational(1,3)+s, sp.Rational(1,3)-s, sp.Rational(1,3))
    Q2 = (sp.Rational(2,3)-2*s**2)/kap
    # Work with symbolic scalar amplitude A, substitute its squared constraint.
    A = sp.symbols("A", real=True)
    d = sp.diag(-1, *(L**2*t**(2*ex) for L,ex in zip((L1,L2,L3),p)))
    inv = d.inv()
    N=range(4)
    def simp(v):
        return sp.simplify(sp.powsimp(v, force=True))
    G = {(a,b,c):simp(sum(inv[a,l]*(sp.diff(d[l,c],coords[b])+
         sp.diff(d[l,b],coords[c])-sp.diff(d[b,c],coords[l]))/2 for l in N))
         for a,b,c in it.product(N,repeat=3)}
    R = {(a,b,c,e):simp(sp.diff(G[a,e,b],coords[c])-sp.diff(G[a,c,b],coords[e])+
         sum(G[a,c,l]*G[l,e,b]-G[a,e,l]*G[l,c,b] for l in N))
         for a,b,c,e in it.product(N,repeat=4)}
    ric = sp.Matrix(4,4,lambda b,e:simp(sum(R[a,b,a,e] for a in N)))
    phi = A*sp.log(t)
    grad = sp.Matrix([sp.diff(phi,c) for c in coords])
    trace_reversed=ric-kap*grad*grad.T
    for v in trace_reversed:
        assert simp(v.subs(A**2,Q2))==0, v
    scalar=simp(sp.trace(inv*ric))
    kinetic=simp((grad.T*inv*grad)[0])
    stress=grad*grad.T-d*kinetic/2
    einstein=ric-d*scalar/2
    for v in einstein-kap*stress:
        assert simp(v.subs(A**2,Q2))==0, v
    wave=simp(sum(inv[a,b]*(sp.diff(phi,coords[a],coords[b])-
        sum(G[c,a,b]*grad[c] for c in N)) for a,b in it.product(N,repeat=2)))
    assert wave==0
    K=simp(sum(d[a,a]*inv[b,b]*inv[c,c]*inv[e,e]*R[a,b,c,e]**2
        for a,b,c,e in it.product(N,repeat=4)))
    expected=4/t**4*(sum(i**2*(i-1)**2 for i in p)+sum(i**2*j**2 for i,j in it.combinations(p,2)))
    assert simp(K-expected)==0
    assert simp(scalar+(sp.Rational(2,3)-2*s*s)/t**2)==0
    # Invariants: expansion and shear (half of squared trace-free expansion).
    expansion=simp(sum(i/t for i in p))
    shear=simp(sum((i/t-expansion/3)**2 for i in p)/2)
    assert simp(expansion-1/t)==0
    assert simp(shear-s*s/t**2)==0
    print("Symbolic Ricci tensor:", ric)
    print("Scalar curvature:", scalar)
    print("Kretschmann:", sp.factor(K))
    print("Expansion:", expansion, "shear squared:", shear)
    print("All 16 trace-reversed + 16 Einstein residual components and scalar wave equation vanish.")
    return True

def circle_dimension(z):
    """Gaussian Poisson inversion avoids extreme sums for small z.
    Directly evaluated moment at z>=pi; cutoff e^-50, floating point."""
    if not z>0:
        raise ValueError("heat time must be positive")
    if z<math.pi:
        return 1-circle_dimension(math.pi**2/z)
    K=max(1, math.ceil(math.sqrt(50/z)))
    trace=1.0
    moment=0.0
    for k in range(1,K+1):
        v=math.exp(-z*k*k)
        trace+=2*v
        moment+=2*k*k*v
    return 2*z*moment/trace

def spectral_dimension(diffusion_time, lengths):
    return sum(circle_dimension(4*math.pi**2*diffusion_time/L**2) for L in lengths)

def n_audit():
    R=2.0
    target=1/6
    B=math.log(2)
    times=[1e-12,1e-7,1e-3,1]
    lengths=(1.,.01,.0001) # slice t=t0; illustration only
    ds=[spectral_dimension(tau,lengths) for tau in times]
    for tau,d,expected in zip(times,ds,[3,2,1,0]):
        assert abs(d-expected)<1e-5,(tau,d,expected)
        print(f"diffusion_time={tau:g}, d_s={d:.12g}")
    print("n,s,scalar_curvature_at_t1,axis_redshift_ratio,Riemann_metric_error_bound")
    prev=math.inf
    for n in [0,1,2,4,8,16,32]:
        s=target+(1/12)*2.**(-n)
        r=R**(2*s)
        err=math.expm1(2*B*(1/12)*2.**(-n))
        assert err<prev
        prev=err
        assert abs((s-target)-(1/12)*2.**(-n))<1e-15
        # Compare exact spatial scale factors on slab [1/2,2].
        for t in [.5,1.,2.]:
            for p,p0 in zip((1/3+s,1/3-s,1/3),(1/3+target,1/3-target,1/3)):
                ratio=t**(p-p0)
                assert math.exp(-B*(1/12)*2.**(-n))-1e-15 <= ratio <= math.exp(B*(1/12)*2.**(-n))+1e-15
        print(f"{n},{s:.12g},{-(2/3-2*s*s):.12g},{r:.12g},{err:.12g}")
    assert abs(r-R**(2*target))<1e-9
    print("All four spectral regimes, distortion and redshift convergence checks passed.")
if __name__=="__main__":
    symbolic_tensor_audit()
    n_audit()
