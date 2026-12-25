"""RS-25: independent symbolic and numerical scale-space selection audit.
Synthetic detector outputs only. Python 3 + sympy, numpy, scipy.
"""
import sympy as s
import numpy as np
from scipy.integrate import quad

D,t,x,z,C=s.symbols("D t x z C",positive=True)
G=s.exp(-x*x/(4*D*t))/s.sqrt(4*s.pi*D*t)
assert s.simplify(s.diff(G,t)-D*s.diff(G,x,2))==0
cost=lambda x:(x-z)**2+C*x*x
p=z/(1+C)
assert s.simplify(cost(x)-cost(p)-(1+C)*(x-p)**2)==0
assert s.simplify(s.diff(cost(x),x).subs(x,p))==0
a,shift,k=s.symbols("a shift k",real=True)
w=lambda k:s.exp(-a*(k*k+2*shift*k))
assert s.simplify(w(k+1)-w(k)*s.exp(-a*(2*k+2*shift+1)))==0
assert s.simplify(w(k+2)*w(k)-s.exp(-2*a)*w(k+1)**2)==0
r,V=s.symbols("r V",real=True)
assert s.simplify(r*r*(2*D)+2*D*(1-r*r)-2*D)==0
print("Symbolic: heat PDE, proximal action minimizer, exact recursion, spectral ratio and Gaussian variance fixed point PASS")

# Independent spectral time evolution on a periodic interval [-16.5,15.5).
diff=1.; tau=1/(4*np.log(2)); shift0=.5
N=4096; L=32; dx=L/N
grid=(np.arange(N)-N//2)*dx-shift0
xi=2*np.pi*np.fft.fftfreq(N,d=dx)
src=np.zeros(N); src[N//2]=1/dx
src_ft=np.fft.fft(src)
exact=np.fft.ifft(src_ft*np.exp(-diff*tau*xi**2)).real
analytic=np.exp(-(grid+shift0)**2/(4*diff*tau))/np.sqrt(4*np.pi*diff*tau)
err=np.max(np.abs(exact-analytic))
assert err<1e-12
assert abs(dx*exact.sum()-1)<1e-12
print(f"FFT periodic heat evolution versus real-line kernel (central source, negligible image tails): max error {err:.3g}")
sample=exact[N//2+np.arange(5)*128+64]/exact[N//2+64]
target=2.**(-np.arange(5)*(np.arange(5)+1))
assert np.max(np.abs(sample-target))<1e-12
for k0,(v,a0) in enumerate(zip(sample,target)):
    print(f"scale {k0}: sampled={v:.12g} exact={a0:.12g}")
prev=np.inf
for steps in [8,32,128,512]:
    result=np.fft.ifft(src_ft*(1+tau*diff*xi**2/steps)**(-steps)).real
    er=np.sqrt(dx*np.sum((result-exact)**2))
    assert er<prev; prev=er
    print(f"Variational backward-Euler steps {steps}: L2 error {er:.9g}")
# Test semigroup convolution using a genuine continuous quadrature.
heat=lambda t,x:np.exp(-x*x/(4*t))/np.sqrt(4*np.pi*t)
conv=quad(lambda y:heat(.15,1.2-y)*heat(.23,y),-np.inf,np.inf,epsabs=1e-12)[0]
assert abs(conv-heat(.38,1.2))<1e-11
print("Continuous heat semigroup quadrature PASS")

# Ornstein-Uhlenbeck scale renormalization, exact synchronous coupling.
rng=np.random.default_rng(2525); n=200000
Y=rng.normal(0,np.sqrt(2*diff),n)
X=Y+3.0+.3*rng.normal(size=n)
for s0 in [0.5,1.,2.,4.]:
    rho=np.exp(-s0/2)
    noise=np.sqrt(2*diff*(1-rho*rho))*rng.normal(size=n)
    U=rho*X+noise; W=rho*Y+noise
    e=np.mean(np.abs(U-W)); bound=rho*np.mean(np.abs(X-Y))
    assert abs(e-bound)<1e-12
    assert abs(np.var(W)-2*diff)<.04
    print(f"OU RG s={s0:g}: mean coupled distance={e:.8g}; Gaussian variance={np.var(W):.8g}")
# On log scale, perturb input by mixture of shifted point sources. Heat
# convolution is linear; test sup error <= ||G||inf TV norm difference.
eps=.025; delta=.3
pert=exact*(1-eps)+eps*np.exp(-(grid+shift0-delta)**2/(4*tau))/np.sqrt(4*np.pi*tau)
bound=2*eps/np.sqrt(4*np.pi*tau)
assert np.max(np.abs(pert-exact))<=bound+1e-12
print(f"Input perturbation max envelope error {np.max(np.abs(pert-exact)):.8g} <= TV bound {bound:.8g}")

# Synthetic signed weak-field strain-to-tidal transfer. u dimensionless,
# h_+''=2b in the chosen central calibration. No real detector sensitivity.
freq=2.**np.arange(6); beta=.005
c=beta*2.**(-np.arange(6)*(np.arange(6)+1))
response=-2/freq**2 / np.sqrt(1+(freq/8)**2)
sigma=2e-9 # Fourier coefficient uncertainty in artificial units
Ntime=8192; u=2*np.pi*np.arange(Ntime)/Ntime
basis=np.cos(freq[:,None]*u)
data=(response*c)@basis+rng.normal(0,sigma*np.sqrt(Ntime/2),Ntime)
y=2*basis@data/Ntime
cal=y/response
assert np.all(cal[:3]>0)
print("Synthetic mode, tidal c, signed transfer, nominal SNR, recovered c:")
for j in range(5):
    print(f"{j},{c[j]:.12g},{response[j]:.9g},{abs(response[j]*c[j])/sigma:.8g},{cal[j]:.12g}")
def fit(arr):
    l1=np.log(arr[...,1]/arr[...,0]); l2=np.log(arr[...,2]/arr[...,0])
    alpha=-(l2-2*l1)/2
    sh=(-l1/alpha-1)/2
    return alpha,sh
alpha,sh=fit(cal)
pred=cal[0]*np.exp(-alpha*(9+6*sh))
pred_geo=cal[0]*(cal[1]/cal[0])**3
print(f"Training k=0,1,2 -> alpha={alpha:.10g}, shift={sh:.10g}; holdout k=3 predicted={pred:.10g}, measured={cal[3]:.10g}")
print(f"Geometric-tail prediction from k=0,1 at k=3: {pred_geo:.10g}")
assert abs(alpha-np.log(2))<.002 and abs(sh-.5)<.004
assert abs(pred-cal[3])<5*sigma/abs(response[3])
assert abs(pred_geo-cal[3])>100*sigma/abs(response[3])
# Monte Carlo toy measurement sensitivity and held-out residual.
Y=(response*c)[None,:]+rng.normal(0,sigma,(4000,6))
A=Y/response
al,ss=fit(A)
P=A[:,0]*np.exp(-al*(9+6*ss))
hold=(A[:,3]-P)*abs(response[3])/sigma
print(f"4000 toy injections: k=3 raw >5-sigma fraction {np.mean(np.abs(Y[:,3])>5*sigma):.5f}, k=4 fraction {np.mean(np.abs(Y[:,4])>5*sigma):.5f}; heldout normalized RMS {np.sqrt(np.mean(hold*hold)):.5f}")
assert np.mean(np.abs(Y[:,3])>5*sigma)>.99
assert np.mean(np.abs(Y[:,4])>5*sigma)<.01
# Division-free consistency and rigorous deterministic error formula.
j=1; rho=.25
res=lambda a,b,d:a*d-rho*b*b
assert abs(res(*c[j:j+3]))<1e-20
eta=1e-8; perturbation=np.array([eta,-eta,eta])
aa,bb,dd=c[j:j+3]; bound=eta*(abs(aa)+abs(dd)+2*rho*abs(bb))+(1+rho)*eta**2
assert abs(res(*(c[j:j+3]+perturbation)))<=bound+1e-20
print("Bounded coefficient-noise residual formula PASS")
print("PASS: all exact and synthetic checks. No real astronomical data analyzed.")
