"""RS-24: exact SymPy tensor audit + synthetic observable tests.
Run with Python 3, sympy, numpy, scipy. Not observational data.
"""
import itertools
import sympy as S
import numpy as np
from scipy.integrate import solve_ivp

def tensor_audit(coords, g):
    d = len(coords)
    inv = g.inv().applyfunc(S.simplify)
    G = [[[S.simplify(sum(inv[i,l]*(S.diff(g[l,k],coords[j])+
        S.diff(g[l,j],coords[k])-S.diff(g[j,k],coords[l]))/2 for l in range(d)))
        for k in range(d)] for j in range(d)] for i in range(d)]
    R = {}
    for i,j,k,l in itertools.product(range(d),repeat=4):
        R[i,j,k,l] = S.simplify(S.diff(G[i][l][j],coords[k])-S.diff(G[i][k][j],coords[l])
            +sum(G[i][k][m]*G[m][l][j]-G[i][l][m]*G[m][k][j] for m in range(d)))
    ric = S.Matrix(d,d,lambda j,l:S.simplify(sum(R[i,j,i,l] for i in range(d))))
    scal=S.simplify(sum(inv[j,l]*ric[j,l] for j,l in itertools.product(range(d),repeat=2)))
    ein=(ric-scal*g/2).applyfunc(S.simplify)
    cov={key:S.simplify(sum(g[key[0],i]*R[i,*key[1:]] for i in range(d))) for key in R}
    nz={key:val for key,val in cov.items() if val!=0}
    # Contract with four inverse metrics, retaining only nonzero entries.
    kretsch=S.simplify(sum(z*w*S.prod(inv[i,j] for i,j in zip(a,b))
      for a,z in nz.items() for b,w in nz.items()))
    return inv,ric,scal,ein,cov,kretsch

u,v,x,y=S.symbols("u v x y",real=True)
q,kappa,c=S.symbols("q kappa c",real=True)
b=S.Function("b")(u)
H=-kappa*q*q*(x*x+y*y)/2+b*(x*x-y*y)+c*(x**3-3*x*y*y)
g=S.Matrix([[H,-1,0,0],[-1,0,0,0],[0,0,1,0],[0,0,0,1]])
inv,ric,scal,ein,R,K=tensor_audit((u,v,x,y),g)
expected=S.diag(kappa*q*q,0,0,0)
assert (ric-expected).applyfunc(S.simplify)==S.zeros(4)
assert (ein-expected).applyfunc(S.simplify)==S.zeros(4)
assert scal==0 and K==0
phi=q*u
grad=S.Matrix([S.diff(phi,z) for z in (u,v,x,y)])
assert (grad.T*inv*grad)[0]==0
wave=S.simplify(sum(S.diff((inv*grad)[i],z) for i,z in enumerate((u,v,x,y))))
assert wave==0
for i,j in itertools.product([2,3],repeat=2):
    assert S.simplify(R[0,i,0,j]+S.diff(H,(u,v,x,y)[i],(u,v,x,y)[j])/2)==0
print("PP wave: 16 Ricci and 16 Einstein component identities; wave equation, tidal Hessian, R=K=0 passed.")
print("R_uiuj:",S.Matrix(2,2,lambda i,j:R[0,i+2,0,j+2]))

v,r,theta,phi=S.symbols("v r theta phi",positive=True)
m=S.Function("m")(v)
gv=S.Matrix([[-1+2*m/r,1,0,0],[1,0,0,0],[0,0,r*r,0],[0,0,0,r*r*S.sin(theta)**2]])
iv,rv,sv,ev,RR,KV=tensor_audit((v,r,theta,phi),gv)
assert (ev-S.diag(2*S.diff(m,v)/r**2,0,0,0)).applyfunc(S.simplify)==S.zeros(4)
assert sv==0 and S.simplify(KV-48*m*m/r**6)==0
assert S.simplify(iv[1,1]-(1-2*m/r))==0
print("Vaidya: all 16 Einstein components, scalar and Kretschmann, inverse radial norm passed.")

a=lambda k:2.**(-k*(k+1))
beta=.005; q0=.1; norm=2*np.pi
def bval(u,n):
    return beta*sum(a(k)*np.cos((2**k)*u) for k in range(n+1))
def jacobi(n):
    def rhs(u,Y):
        h=bval(u,n); x,dx,y,dy=Y
        return [dx,(-q0*q0/2+h)*x,dy,(-q0*q0/2-h)*y]
    return solve_ivp(rhs,(0,norm),[0,1,0,1],rtol=2e-11,atol=2e-13,max_step=norm/2048,dense_output=True)
N=5; ts=np.linspace(0,norm,4096,endpoint=False); ref=jacobi(N)
assert ref.success
for n in range(4):
    sol=jacobi(n); assert sol.success
    e=np.max(np.abs(ref.sol(ts)[[0,2]]-sol.sol(ts)[[0,2]]))
    print(f"Jacobi refinement {n}: max absolute screen distance error {e:.8g}")
    assert np.all(sol.sol(ts)[[0,2],1:]>0)
assert np.all(ref.sol(ts)[[0,2],1:]>0)
# Independently infer tidal coefficient using numerical second differences of Jacobi maps.
h=norm/4096; inside=ts[32:-1]; Y=ref.sol(ts)[[0,2]]
Jdd=(Y[:,2:]-2*Y[:,1:-1]+Y[:,:-2])/h**2
recon=(Jdd[0]/Y[0,1:-1]-Jdd[1]/Y[1,1:-1])/2
recon_err=np.max(np.abs(recon[31:]-bval(inside,N)))
print(f"Numerical Jacobi inverse (interior) max |b_reconstructed-b|: {recon_err:.8g}")
assert recon_err<2e-5
# DFT of direct, calibrated tidal measurements (not numerical inverse).
signal=bval(ts,N); coeff=lambda arr,k:2*np.mean(arr*np.cos(2**k*ts))
for k in range(5):
    ck=coeff(signal,k); expected=beta*a(k)
    assert abs(ck-expected)<1e-12
    print(f"dyadic {2**k:3d}: coefficient={ck:.12g}, expected={expected:.12g}")
K=1; missing=K+1; lower=beta*a(missing)/np.sqrt(2)
comp=signal-bval(ts,K)
assert np.sqrt(np.mean(comp**2))>=lower-1e-12
# Deterministic noise (not a stochastic population or telescope sensitivity model).
noise=1e-5*np.cos(4*ts)
dist=np.sqrt(np.mean((signal+noise-bval(ts,K))**2))
assert dist>lower-np.sqrt(np.mean(noise**2))-1e-12
print(f"Bandlimited cutoff {2**K}: RMS separation >= {lower:.9g}; noisy RMS={dist:.9g}")

m0=1.; mu=.02; lam=.25
def mass(v,n):
    return m0+mu*(v+lam*sum(a(k)*np.sin(2**k*v)/2**k for k in range(n+1)))
def mass_rate(v,n):
    return mu*(1+lam*bval(v,n)/beta)
assert np.min(mass_rate(ts,N))>=mu*(1-4*lam/3)
def ray(n):
    return solve_ivp(lambda u,Y:[.5-mass(u,n)/Y[0]],(0,norm),[4.],rtol=1e-11,atol=1e-13,max_step=.02,dense_output=True)
rayref=ray(N)
for n in range(4):
    err=np.max(np.abs(2*mass(ts,N)-2*mass(ts,n)))
    bound=4*mu*lam*a(n+1)/2**(n+1)
    assert err<=bound+1e-12
    diff=np.max(np.abs(ray(n).sol(ts)-rayref.sol(ts)))
    print(f"Vaidya n={n}: horizon-radius error {err:.9g} <= {bound:.9g}, ray error {diff:.9g}")
print("PASS: all exact symbolic and synthetic numerical regression tests.")
