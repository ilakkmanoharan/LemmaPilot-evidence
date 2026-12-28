"""Deterministic synthetic checks, not physical measurements."""
from fractions import Fraction as F
from itertools import product
from math import exp, sqrt, floor, ceil, isclose
import numpy as np

counts = dict(gravity=0, geometry=0, quantum=0)
def check(section, condition):
    assert condition, section
    counts[section] += 1
def C(y): return sum(a*b for a,b in zip((1,-1,-1,1),y))
# Four equally spaced observations. Adversarial bounded errors.
for b,t,s in product(range(-5,6), repeat=3):
    y=[b+t*i+s*q for i,q in enumerate((1,-1,-1,1))]
    check('gravity', C(y)==4*s)
    for e in product((-2,0,2), repeat=4):
        z=[a+c for a,c in zip(y,e)]
        check('gravity', abs(C(z)-4*s)<=8)
G=6.67430e-11; c=299792458; E=100.; r=.1
signal=G*E/c**2/r**2
sigma=1e-12; systematic=1e-13; B=10000
print(f'07D illustrative 100 J mass-equivalent: {signal:.8e} m/s^2; assumed sigma={sigma:g}, B={B}, systematic={systematic:g}, alpha half-width={(1.96*sigma/(2*sqrt(B))+systematic)/signal:.6e}')
# Exact propagated set equals integer budget for each schedule.
for n in range(6):
    for rs in product(range(4),repeat=n):
        reachable={0}
        for radius in rs:
            reachable={x+d for x in reachable for d in range(-radius,radius+1)}
        M=sum(rs)
        check('geometry',reachable==set(range(-M,M+1)))
# Rational update and exact discrete curvature in 1+1.
for lam in (F(0),F(1,4),F(1,2),F(1),F(2)):
    for N in (8,16,32,64,128,256):
        h=F(1,N); q=1+lam*h; a=F(1); hs=float(h); reach=0; tau=0.
        for n in range(N):
            a_next=q*a
            if n:
                a_prev=a/q
                R=2*(a_next-2*a+a_prev)/(h*h*a)
                check('geometry',R==2*lam*lam/q)
            radius=(h/(h*h*a)).__floor__()
            reach+=radius*float(h*h)
            # a smooth timelike constant comoving speed v; no rounding needed for the estimator.
            v=.2/exp(float(lam))
            tau+=hs*sqrt(1-float(a)**2*v*v)
            check('geometry',0<=h/a-radius*h*h<h*h)
            check('geometry',float(a)<=exp(float(lam)*n*hs)+1e-13)
            a=a_next
        expected=1 if lam==0 else (1-exp(-float(lam)))/float(lam)
        # Uniform step cone error: Euler rate <= lam^2 h / 2 on [0,1],
        # reciprocal <= difference in log exponent; quadrature derivative <= lam.
        check('geometry',abs(reach-expected)<=hs*(1+float(lam)+float(lam)**2/2)+1e-12)
        v=.2/exp(float(lam))
        reference=np.trapezoid([sqrt(1-exp(2*float(lam)*j/10000)*v*v) for j in range(10001)], dx=1/10000)
        check('geometry',abs(tau-reference)<=2*hs+1e-8)
        if lam==1:
            print(f'03D h=1/{N} reach={reach:.8f}, exact={expected:.8f}, R_h={float(2*lam*lam/q):.8f}, tau={tau:.8f}')
# Matrices: explicit flagged quantum erasure isometry and complement.
rng=np.random.default_rng(20261228)
def partial(rho,m,n,trace_env=True):
    T=rho.reshape(m,n,m,n)
    return np.trace(T,axis1=1,axis2=3) if trace_env else np.trace(T,axis1=0,axis2=2)
def td(a,b): return np.abs(np.linalg.eigvalsh(a-b)).sum()/2
for d in range(2,7):
    D=d+1
    for p in np.linspace(0,1,21):
        V=np.zeros((D*D,d))
        for i in range(d):
            V[i*D+d,i]=sqrt(1-p)
            V[d*D+i,i]=sqrt(p)
        check('quantum',np.allclose(V.T@V,np.eye(d)))
        for _ in range(10):
            A=rng.normal(size=(d,d))+1j*rng.normal(size=(d,d))
            rho=A@A.conj().T; rho/=np.trace(rho)
            glob=V@rho@V.T
            ext=partial(glob,D,D)
            env=partial(glob,D,D,False)
            expected=np.zeros((D,D),complex); expected[:d,:d]=(1-p)*rho; expected[d,d]=p
            comp=np.zeros((D,D),complex); comp[:d,:d]=p*rho; comp[d,d]=1-p
            check('quantum',np.allclose(ext,expected))
            check('quantum',np.allclose(env,comp))
            check('quantum',np.allclose(V.T@glob@V,rho))
        # Orthogonal-pair trace distance
        a=np.zeros((d,d)); a[0,0]=1
        b=np.zeros((d,d)); b[1,1]=1
        check('quantum',isclose(td(partial(V@a@V.T,D,D),partial(V@b@V.T,D,D)),1-p,abs_tol=1e-12))
        # Bell/reference fidelity after identity on accessible, maximally mixed fill on erasure.
        phi=np.eye(d).reshape(-1)/sqrt(d)
        bell=np.outer(phi,phi)
        decoded=(1-p)*bell+p*np.eye(d*d)/(d*d)
        check('quantum',isclose(float(phi@decoded@phi),1-p+p/d**2,abs_tol=1e-12))
# Graph-dependent finite endpoint access for four time horizons.
for N in (8,16,32,64):
    q=F(1)+F(1,N); h=F(1,N); a=F(1)
    radii=[]
    for _ in range(N):
        radii.append(floor(h/(h*h*a))); a*=q
    budget=sum(radii)
    endpoints=list(range(-2*budget,2*budget+1))
    previous=0
    for R in (0,budget//4,budget//2,budget):
        access=sum(abs(x)<=R for x in endpoints)
        check('quantum',previous<=access<=len(endpoints)); previous=access
print('PASS', counts, 'TOTAL',sum(counts.values()))
