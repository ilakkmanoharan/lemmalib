"""RS-26 independent covariant-model reduction and real-strain feasibility audit.
Requires Python 3, sympy, numpy, scipy, h5py. Optional --data-dir.
No observations test a prediction of the covariant action: its homogeneous
linear tensor source is zero. Fixed toy waveform injections use real off-source noise.
"""
import argparse, hashlib, itertools, pathlib, urllib.request
import numpy as np
import sympy as S
from scipy.integrate import solve_ivp

def tensor_check():
    t,x,y,z=S.symbols("t x y z",positive=True)
    k=S.symbols("kappa",positive=True); A=S.sqrt(2/k)
    coords=(t,x,y,z); g=S.diag(-1,t*t,t*t,t*t); inv=g.inv()
    G=[[[S.simplify(sum(inv[i,l]*(S.diff(g[l,m],coords[j])+S.diff(g[l,j],coords[m])-S.diff(g[j,m],coords[l]))/2 for l in range(4))) for m in range(4)] for j in range(4)] for i in range(4)]
    Ric=S.Matrix(4,4,lambda j,l:S.simplify(sum(S.diff(G[i][l][j],coords[i])-S.diff(G[i][i][j],coords[l])+sum(G[i][i][m]*G[m][l][j]-G[i][l][m]*G[m][i][j] for m in range(4)) for i in range(4))))
    R=S.simplify(sum(inv[i,j]*Ric[i,j] for i,j in itertools.product(range(4),repeat=2)))
    E=(Ric-R*g/2).applyfunc(S.simplify)
    T=A*S.log(t); V=A*A/t**2
    grad=S.Matrix([S.diff(T,c) for c in coords]); kin=(grad.T*inv*grad)[0]
    stress=grad*grad.T-g*(kin/2+V)
    assert (E-k*stress).applyfunc(S.simplify)==S.zeros(4)
    box=S.simplify(sum(S.diff(t**3*(inv*grad)[i],coords[i]) for i in range(4))/t**3)
    assert S.simplify(box-(-2*V/A))==0
    H,v,a,F,FT,Gc,GT,K,L,P,Q,VT=S.symbols("H v a F FT G GT K L P Q VT")
    clock=a+3*H*v+VT-FT*K/2+GT*P/2
    modes=F*L+(3*H*F+FT*v)*K+Gc*Q
    rho=v*a+VT*v+FT*v*K/2+F*L+GT*v*P/2+Gc*Q
    assert S.expand(rho+3*H*(v*v+F*K)-v*clock-modes)==0
    print("Exact coasting background: all 16 Einstein components, scalar equation and tower continuity identity PASS")
    print("Einstein tensor:",E)

def relaxation_check():
    tau=np.linspace(0,1,401)
    for gamma in (4.,8.,16.,32.):
        eps=1/gamma**2
        for lam in (1.,4.,16.):
            sol=solve_ivp(lambda t,Y:[Y[1],(-Y[1]-lam*Y[0])/eps],(0,1),[1.,-lam],
                          method="Radau",rtol=2e-10,atol=2e-12,t_eval=tau)
            assert sol.success
            error=np.max(np.abs(sol.y[0]-np.exp(-lam*tau)))
            bound=eps*lam/np.sqrt(2)
            assert error<=bound+1e-9
            print(f"relaxation gamma={gamma:g}, lambda={lam:g}: max_error={error:.9g}, theorem_bound={bound:.9g}")

def nonlinear_check():
    A=np.sqrt(2.); gamma=5.; lam=np.array([1.,4.,9.]); t=np.linspace(1,2,151)
    def rhs(t,Y):
        T,v,H,logA=Y[:4]; p,vel=Y[4:7],Y[7:10]
        F=np.exp((gamma-2)*T/A); FT=(gamma-2)*F/A
        G=np.exp((gamma-4)*T/A); GT=(gamma-4)*G/A
        V=A*A*np.exp(-2*T/A); VT=-2*V/A
        K=vel@vel; P=(lam*p)@p
        return np.r_[v,-3*H*v-VT+FT*K/2-GT*P/2,-(v*v+F*K)/2,H,vel,
                -(3*H+FT*v/F)*vel-G/F*lam*p]
    def run(d):
        p=d*np.array([1.,0.,-.7]); vel=-lam*p/gamma
        rho=A*A/2+A*A+(vel@vel+(lam*p)@p)/2
        Y=np.r_[0,A,np.sqrt(rho/3),0,p,vel]
        sol=solve_ivp(rhs,(1,2),Y,rtol=1e-11,atol=1e-13,t_eval=t)
        assert sol.success
        T,v,H,logA=sol.y[:4]; p,vel=sol.y[4:7],sol.y[7:10]
        F=np.exp((gamma-2)*T/A); G=np.exp((gamma-4)*T/A); V=A*A*np.exp(-2*T/A)
        rho=v*v/2+F*np.sum(vel*vel,axis=0)/2+V+G*np.sum(lam[:,None]*p*p,axis=0)/2
        C=np.max(np.abs(3*H*H-rho))
        assert C<1e-8 and np.all(np.diff(rho)<=1e-10)
        assert np.max(np.abs(p[1]))==0 and np.max(np.abs(vel[1]))==0
        background=np.vstack([A*np.log(t),A/t,1/t,np.log(t)])
        error=np.max(np.abs(sol.y[:4]-background))
        return error,C
    previous=None
    for delta in [.02,.01,.005,.0025]:
        err,C=run(delta)
        if previous is not None: assert 3.8<previous/err<4.2
        previous=err
        print(f"nonlinear scalar tower delta={delta:g}: clock/metric error={err:.9g}, Friedmann residual={C:.3g}, initially absent mode exactly zero")

def backreaction_check():
    # Evaluate test-field potential-to-background density ratio in log units.
    # It is NOT a coupled solution when the ratio exceeds unity.
    tau=.1; amp=.01; lam=1.
    for gamma in (4.,8.,16.,32.,64.):
        eps=1/gamma**2
        sol=solve_ivp(lambda t,Y:[Y[1],(-Y[1]-lam*Y[0])/eps],(0,tau),[amp,-lam*amp],
                      method="Radau",rtol=1e-11,atol=1e-13)
        y=sol.y[0,-1]
        logratio=(np.log(lam/6)+gamma*(gamma-2)*tau+2*np.log(abs(y)))/np.log(10)
        print(f"frozen-background backreaction gamma={gamma:g}, tau={tau:g}: log10(potential/background rho)={logratio:.9g}")
    print("WARNING: relaxation limit is not uniform in gravitational backreaction at fixed nonzero amplitude.")

BASE="https://gwosc.org/GW150914data/"
HASHES={"H-H1_LOSC_4_V2-1126259446-32.hdf5":"50441a42c13fc1f14e5c4ea5527f1515",
        "L-L1_LOSC_4_V2-1126259446-32.hdf5":"361ae6a040a9fef7897b1e0124d5b0a1"}
def get(path,local,download):
    if not local.exists() and download:
        urllib.request.urlretrieve(BASE+path,local)
    if not local.exists(): raise FileNotFoundError(f"Missing {local}; run with --download from authorized GWOSC data.")
    return local

def detector_check(data,download):
    import h5py
    fs=4096; duration=2; n=fs*duration; ts=np.arange(n)/fs
    freq=40*2.**np.arange(4); win=np.hanning(n)
    C=np.cos(2*np.pi*freq[:,None]*ts); Sine=np.sin(2*np.pi*freq[:,None]*ts)
    weights=2.**(-np.arange(4)*(np.arange(4)+1)); strain_ratio=weights/4.**np.arange(4)
    ref_amp=1e-21 # arbitrary injection, not predicted by action
    amps=ref_amp*strain_ratio
    signal=amps@C
    starts=[i for i in range(0,32,duration) if i+duration<=14 or i>=18]
    for det in ["H1","L1"]:
        name=f"{det[0]}-{det}_LOSC_4_V2-1126259446-32.hdf5"; path=get(name,data/name,download)
        digest=hashlib.md5(path.read_bytes()).hexdigest()
        assert digest==HASHES[name], (name,digest)
        with h5py.File(path,"r") as fh:
            strain=fh["strain/Strain"][:]; dq=fh["quality/simple/DQmask"][:]
            inj=fh["quality/injections/Injmask"][:]
            assert len(strain)==32*fs and fh["strain/Strain"].attrs["Xspacing"]==1/fs
            assert fh["strain/Strain"].attrs["Xstart"]==1126259446
        assert np.isfinite(strain).all() and np.all(dq==127)
        clean=[i for i in starts if np.all((inj[i:i+duration]&3)==3)]
        assert len(clean)==len(starts)==14
        print(f"{det}: MD5 {digest}, {len(strain)} samples, DQ unique={np.unique(dq)}, injection masks={np.unique(inj)}, {len(clean)} off-source 2s segments; CW flag all clear={bool(np.all(inj&8))}")
        def project(h): return 2*((C*(win*h)).sum(axis=1))/win.sum()
        # phase fixed at segment start; amplitudes in calibrated strain.
        noise=np.array([project(strain[s*fs:s*fs+n]) for s in clean])
        injected=np.array([project(strain[s*fs:s*fs+n]+signal) for s in clean])
        errors=np.max(np.abs((injected-noise)-amps[None,:]),axis=0)
        # Finite symmetric Hann gives tiny harmonic leakage: compute exact design response.
        response=project(signal)
        assert np.max(np.abs(injected-noise-response[None,:]))<1e-30
        sigma=noise.std(axis=0,ddof=1)
        asdpath=get(f"P1500238/{det}-GDS-CALIB_STRAIN.txt",data/f"{det}-GDS-CALIB_STRAIN.txt",download)
        asd=np.loadtxt(asdpath); asdv=np.interp(freq,asd[:,0],asd[:,1])
        sig_asd=asdv*np.sqrt(1.5/duration)
        print(f"{det}: public measured average ASD, empirical projection SD, nominal injected mode SNR and 5-SD base amplitude floor")
        for k in range(4):
            print(f"{det},k={k},f={freq[k]:g}, ASD={asdv[k]:.7g}, offsource_sd={sigma[k]:.7g}, nominal_mode_amp={amps[k]:.7g}, nominal_empirical_SNR={abs(amps[k])/sigma[k]:.7g}, base_amp_5sd={5*sigma[k]/strain_ratio[k]:.7g}, ASD_based_sigma={sig_asd[k]:.7g}, injection_recovery_error={errors[k]:.4g}")
        print(f"{det}: injected-mode design response agrees with differences; max absolute roundoff={np.max(np.abs(injected-noise-response[None,:])):.3g}")
    print("REAL DATA FEASIBILITY ONLY: artificial 40-Hz dyadic template injected into measured off-source strain; not fitted to GW150914 and no detection claim. L1 CW hardware-injection flag is not clear. 14 windows per detector, no calibrated p-value.")

def main():
    p=argparse.ArgumentParser(); p.add_argument("--data-dir",type=pathlib.Path,default=pathlib.Path(__file__).parent)
    p.add_argument("--download",action="store_true"); p.add_argument("--no-detector",action="store_true")
    a=p.parse_args(); a.data_dir.mkdir(parents=True,exist_ok=True)
    tensor_check(); relaxation_check(); nonlinear_check(); backreaction_check()
    if not a.no_detector: detector_check(a.data_dir,a.download)
    print("PASS: independent mathematical and numerical audits.")
if __name__=="__main__":main()
