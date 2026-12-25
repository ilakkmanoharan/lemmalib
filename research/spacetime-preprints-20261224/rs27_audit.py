"""RS-27: exact identities, coupled homogeneous Galerkin experiments,
weak-field TT source and Schwarzschild test-field checks.
Dependencies: Python 3, numpy, scipy, sympy. No observational inference."""
import os
os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
os.environ.setdefault("OMP_NUM_THREADS", "1")
import numpy as np
from scipy.integrate import solve_ivp
import sympy as sp

KAPPA=1.; MASS2=1.; G=.5

def potential(u):
    return MASS2*u*u/2 + G*u**3/(1+u*u)

def force(u):
    return MASS2*u + G*u*u*(3+u*u)/(1+u*u)**2

def symbolic():
    x,m,g,H,K,E,kap=sp.symbols('x m g H K E kap',real=True)
    Q=x**3/(1+x*x)
    assert sp.simplify(sp.diff(Q,x)-x*x*(3+x*x)/(1+x*x)**2)==0
    assert sp.simplify(sp.diff(Q,x,2)-2*x*(3-x*x)/(1+x*x)**3)==0
    assert sp.simplify(sp.diff(Q,x)-(3*x*x-x**4*(5+3*x*x)/(1+x*x)**2))==0
    assert sp.expand(6*H*(-kap*K/2)-kap*(-3*H*K))==0
    # exact TT contraction for physical plane waves with q=(k,k,0)
    A,k=sp.symbols('A k', real=True)
    e=sp.Matrix([1,-1,0])/sp.sqrt(2); z=sp.Matrix([0,0,1])
    q=sp.Matrix([k,k,0]); pol=e*e.T-z*z.T
    Pi=sp.Matrix([[0,-A*A*k*k/2,0],[-A*A*k*k/2,0,0],[0,0,0]])
    assert pol*q==sp.zeros(3,1)
    assert sp.trace(pol)==0 and sp.trace(pol*pol)==2
    assert sp.simplify(sp.trace(pol*Pi)/2-A*A*k*k/4)==0
    # cubic interaction-dependent source at q=(2k,k,0).
    # phi2=-3g t^2 F^2/2 + O(t^4); T_ij^(3)=-6g t^2 F d_i F d_j F.
    t,g=sp.symbols('t g', real=True)
    X,Y=sp.symbols('X Y', real=True)
    F=sp.cos(X)+sp.cos(Y)
    D=sp.Matrix([-k*sp.sin(X),-k*sp.sin(Y),0])
    # Fourier cosine coefficient via exact normalized double integration.
    e2=sp.Matrix([1,-2,0])/sp.sqrt(5)
    pol2=e2*e2.T-z*z.T
    mix=sp.expand_trig(-6*g*t*t*F*(D.T*pol2*D)[0]/2)
    C=sp.integrate(sp.integrate(mix*sp.cos(2*X+Y),(X,0,2*sp.pi)),(Y,0,2*sp.pi))/(2*sp.pi**2)
    assert sp.simplify(C+9*g*t*t*k*k/20)==0
    # waveform forced by cosine-squared scalar oscillation
    S,t,O,w=sp.symbols('S t O w', real=True,nonzero=True)
    h=S/2*((1-sp.cos(O*t))/O**2+(sp.cos(2*w*t)-sp.cos(O*t))/(O**2-4*w**2))
    assert sp.simplify(sp.diff(h,t,2)+O*O*h-S*sp.cos(w*t)**2)==0
    assert h.subs(t,0)==0 and sp.diff(h,t).subs(t,0)==0
    # Schwarzschild potential and tortoise derivative
    M,r,l,mu=sp.symbols('M r l mu', positive=True)
    f=1-2*M/r
    V=f*(mu**2+l*(l+1)/r**2+2*M/r**3)
    rs=r+2*M*sp.log(r/(2*M)-1)
    assert sp.simplify(sp.diff(rs,r)-1/f)==0
    assert sp.limit(V,r,2*M,dir='+')==0
    print("Symbolic: rational force and derivative, remainder, constraint, TT contraction, cubic mixed harmonic, forced tensor solution, Schwarzschild horizon limit PASS")

def simulate(n, seed, grid=2048,T=6.):
    z=np.arange(grid)*2*np.pi/grid
    modes=np.arange(n+1,dtype=float)
    basis=np.cos(np.outer(z,modes)); basis[:,1:]*=np.sqrt(2)
    proj=basis.T/grid
    q=np.zeros(n+1)
    q[1]=.25/np.sqrt(2)
    if seed=="tail":
        q[2:]=.12*modes[2:]**(-3)
    v=np.zeros_like(q)
    def energy(q,v):
        return (v@v+(modes*q)@(modes*q))/2+np.mean(potential(basis@q))
    E0=energy(q,v); H0=np.sqrt(KAPPA*E0/3)
    def rhs(t,y):
        q,v=y[:n+1],y[n+1:2*n+2]
        H=y[-2]; K=v@v
        return np.r_[v,-3*H*v-modes*modes*q-proj@force(basis@q),-KAPPA*K/2,H]
    ts=np.linspace(0,T,301)
    sol=solve_ivp(rhs,(0,T),np.r_[q,v,H0,0.],t_eval=ts,method='DOP853',
        atol=2e-12,rtol=2e-10)
    assert sol.success
    qs=sol.y[:n+1]; vs=sol.y[n+1:2*n+2]; H=sol.y[-2]
    energies=np.array([energy(q,v) for q,v in zip(qs.T,vs.T)])
    assert np.max(np.diff(energies))<1e-9
    residual=np.max(np.abs(3*H**2-KAPPA*energies))
    assert residual<2e-8
    assert np.min(H-H0/(1+3*H0*ts)) > -1e-8
    Ricci=KAPPA*(4*energies-3*np.sum(vs*vs,axis=0))
    Kretsch=12*((-KAPPA*np.sum(vs*vs,axis=0)/2+H**2)**2+H**4)
    assert np.max(np.abs(Ricci)) <=4*KAPPA*E0+1e-8
    assert np.max(Kretsch) <=60*H0**4+1e-8
    print(f"{seed} N={n}, E0={E0:.10g}, ET={energies[-1]:.10g}, constraint={residual:.3g}, peak_R={max(abs(Ricci)):.8g}, peak_Kretsch={max(Kretsch):.8g}")
    if seed=="single":
        acc=rhs(0,sol.y[:,0])[n+1:2*n+2]
        # cos coefficient = sqrt(2) times orthonormal coefficient
        acc2=np.sqrt(2)*acc[2]
        leading=-G*3*.25**2/2
        assert abs(acc2-leading)<=abs(G)*10*.25**4+1e-12
        assert abs(acc2)>0.02 and np.max(abs(qs[2]))>1e-4
        E2=(vs[2]**2+(4+MASS2)*qs[2]**2)/2
        assert max(E2)>1e-6
        print(f"single-mode birth: q2''(0) cosine coefficient={acc2:.10g}, leading={leading:.10g}; peak E2={max(E2):.10g}; max cosine amplitudes q2={np.sqrt(2)*max(abs(qs[2])):.7g}, q4={np.sqrt(2)*max(abs(qs[4])):.7g}, q8={np.sqrt(2)*max(abs(qs[8])):.7g}")
    return qs,vs,H,sol.y[-1]

def exact_harmonics():
    # F(A cos z)=1+1/(a+b cos(2z))-2/(a+b cos(2z))^2.
    # Geometric Fourier series and differentiation in a (holding b fixed).
    A=.8; b=A*A/2; a=1+b; s=np.sqrt(1+A*A); r=-b/(a+s)
    z=np.arange(8192)*2*np.pi/8192
    x=A*np.cos(z); f=x*x*(3+x*x)/(1+x*x)**2
    for j in (1,2,3,4,5,8):
        expected=(2*r**j/s)*(-2*j/s-1/s**2)
        measured=2*np.mean(f*np.cos(2*j*z))
        assert abs(expected-measured)<3e-14 and expected!=0.
        print(f"Born cosine mode {2*j}, exact force coefficient={expected:.10g}, quadrature={measured:.10g}")
    assert -1<r<0
    print("All even harmonic coefficient formula checked on six modes, including non-dyadic modes.")

def run():
    symbolic()
    exact_harmonics()
    simulate(16,"single")
    a=simulate(16,"single",grid=4096)
    b=simulate(16,"single",grid=2048)
    qerr=max(np.max(abs(x-y)) for x,y in zip(a,b))
    assert qerr<1e-9
    print(f"quadrature refinement max component difference={qerr:.3g}")
    ref=simulate(64,"tail")
    last=None
    for n in (4,8,16,32):
        q,v,H,B=simulate(n,"tail")
        nq=np.pad(q,((0,64-n),(0,0))); nv=np.pad(v,((0,64-n),(0,0)))
        error=np.max(np.sqrt(np.sum((1+np.arange(65)[:,None]**2)*(nq-ref[0])**2+(nv-ref[1])**2,axis=0)+(H-ref[2])**2+(B-ref[3])**2))
        print(f"N={n} vs reference N=64 sup H1xL2xR² norm={error:.9g}")
        if last is not None: assert error<last
        last=error
    print("PASS: finite numerical validation, not general inhomogeneous Einstein PDE or empirical GW evidence.")
if __name__=="__main__":
    run()
