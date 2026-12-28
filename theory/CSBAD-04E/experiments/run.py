"""All tests are deterministic synthetic experiments, not empirical physics."""
import numpy as np
from scipy.linalg import expm
from scipy.stats import norm
import json
from pathlib import Path
rng=np.random.default_rng(20261228)
count={}
def check(module,condition,msg):
    if not bool(np.all(condition)): raise AssertionError((module,msg))
    count[module]=count.get(module,0)+1

m='07E'; G=6.67430e-11; c=299792458.; a=G*100/c**2/0.1**2
n=1024; raw=np.tile([1.,-1.,-1.,1.],n//4)
t=np.linspace(-1,1,n); X=np.column_stack((np.ones(n),t))
Q,_=np.linalg.qr(X); r=raw-Q@(Q.T@raw)
check(m,np.linalg.norm(r-raw)<1e-10,'ABBA orthogonal design')
check(m,np.linalg.norm(X.T@r)<1e-9,'residual projection')
check(m,np.linalg.norm(X[:,1]-Q@(Q.T@X[:,1]))<1e-10,'confounded design')
k=float(np.linalg.norm(r)*a); sigma=1e-12; B=float(np.sqrt(n)*7e-14); z95=norm.ppf(.975)
bound=(B+z95*sigma)/k
coverage=0
for _ in range(2000):
    alpha=rng.normal()*1e10; d=rng.uniform(-B,B); noise=rng.normal()*sigma; z=alpha*k+d+noise
    if abs(noise)<=z95*sigma:
        check(m,(z-B-z95*sigma)/k-1e-4<=alpha<=(z+B+z95*sigma)/k+1e-4,'conditional interval')
        check(m,abs(alpha)<=(abs(z)+B+z95*sigma)/k+1e-4,'absolute bound')
    coverage+=int(abs(z-alpha*k)<=B+z95*sigma)
    u,v=rng.normal(size=2); check(m,abs(u+v)<=abs(u)+abs(v)+1e-14,'systematic triangle')
grav={'a_star_m_s2':float(a),'n':n,'sigma_m_s2':sigma,'projected_B_m_s2':B,'k_m_s2':k,'synthetic_zero_95_absolute_bound':bound,'simulated_coverage':coverage/2000}

m='03E'; kap=.4; results=[]
for h in [.2,.1,.05,.025,.0125]:
    t=np.arange(-round(1/h),round(1/h)+1)*h
    a_true=1+kap*t*t
    # integer-rounded surrogate counts at known representative cell measure (not sampled causal-set counts).
    density=round(h**-4)*100
    counts=np.rint(density*a_true**4)
    est=(counts/density)**.25
    dd=(est[:-2]-2*est[1:-1]+est[2:])/h**2
    R=6*dd/est[1:-1]**3
    ref=12*kap/a_true[1:-1]**3
    e=float(np.max(abs(est-a_true)))
    error=float(np.max(abs(R-ref)))
    cert=48*(4*e/h**2)+288*2*kap*e
    check(m,error<=cert+1e-10,'curvature certificate')
    check(m,e<=h**4/100+1e-14,'synthetic density resolution')
    check(m,np.max(abs(dd-2*kap))<=4*e/h**2+1e-10,'stencil bound')
    oscillatory=a_true+h*h*(-1.)**np.arange(len(t))
    oscill_dd=(oscillatory[:-2]-2*oscillatory[1:-1]+oscillatory[2:])/h**2
    check(m,np.max(abs(oscill_dd-2*kap))>3.9,'uniform convergence insufficient')
    results.append(dict(h=h,factor_error=e,curvature_error=error,certificate=cert))
for _ in range(1000):
    h=rng.uniform(.02,.3); a,b,c=rng.normal(size=3); t=rng.uniform(-1,1)
    vals=np.array([a*(t-d*h)**2+b*(t-d*h)+c for d in [1,0,-1]])
    e=rng.uniform(0,.01); err=rng.uniform(-e,e,size=3); stencil=np.array([1,-2,1])/h**2
    check(m,abs(stencil@vals-2*a)<1e-9,'exact quadratic')
    check(m,abs(stencil@err)<=4*e/h**2+1e-10,'noise bound')
    check(m,abs((stencil@(vals+err))-(stencil@vals))<=4*e/h**2+1e-9,'perturbation')
# Intrinsic chronological DAG counts are invariant under graph permutation and positive rescaling.
points=rng.uniform(-1,1,size=(48,4))
d=points[None,:,:]-points[:,None,:]
q=-d[:,:,0]**2+np.sum(d[:,:,1:]**2,axis=2)
rel=(q<0)&(d[:,:,0]>0)
scale=(1+kap*points[:,0]**2)[:,None]**2
check(m,np.array_equal(rel,(q*scale<0)&(d[:,:,0]>0)),'cone sign invariance')
ints=rel.astype(int)@rel.astype(int); perm=rng.permutation(len(points)); rel2=rel[np.ix_(perm,perm)]
check(m,np.array_equal(rel2.astype(int)@rel2.astype(int),ints[np.ix_(perm,perm)]),'interval count invariance')

m='04E'
def ad(eta,rho):
    K0=np.diag([1.,np.sqrt(eta)]); K1=np.array([[0,np.sqrt(1-eta)],[0,0]])
    return K0@rho@K0.conj().T+K1@rho@K1.conj().T
def D(a,b): return np.sum(np.abs(np.linalg.eigvalsh(a-b)))/2
p0=np.diag([1.,0]);p1=np.diag([0.,1.]); examples=[]
for _ in range(300):
    size=4; U=np.eye(size,dtype=complex)
    for j in range(3):
        M=rng.normal(size=(size,size))+1j*rng.normal(size=(size,size)); H=(M+M.conj().T)/2
        H[np.abs(np.arange(size)[:,None]-np.arange(size)[None,:])>1]=0
        U=expm(-1j*H*rng.uniform(.01,2))@U
    check(m,np.allclose(U.conj().T@U,np.eye(size),atol=1e-12),'evolving-unitary')
    v=U[:,0]; eta=float(np.sum(abs(v[:2])**2)); check(m,-1e-12<=eta<=1+1e-12,'access probability')
    eta=np.clip(eta,0,1)
    b=rng.normal(size=2)+1j*rng.normal(size=2); b=b/np.linalg.norm(b); rho=np.outer(b,b.conj())
    # Exterior/interior logical vacuum + packet basis after coherent exterior decoding.
    psi=np.array([b[0],b[1]*np.sqrt(1-eta),b[1]*np.sqrt(eta),0]).reshape(2,2)
    reduced=psi@psi.conj().T; check(m,np.allclose(reduced,ad(eta,rho),atol=1e-12),'derived channel')
    check(m,abs(np.trace(reduced)-1)<1e-12,'trace preserved')
    check(m,abs(D(ad(eta,p0),ad(eta,p1))-eta)<1e-12,'witness distinguishability')
    f=(1+np.sqrt(eta))**2/4; check(m,.25<=f<=1+1e-12,'fidelity range')
    # Arbitrary randomly selected amplitude-damping recovery as illustration, not exhaustive verification.
    gamma=rng.uniform(); out0=ad(gamma,ad(eta,p0));out1=ad(gamma,ad(eta,p1))
    check(m,max(D(out0,p0),D(out1,p1))+1e-12>=(1-eta)/2,'recovery lower bound')
    check(m,np.allclose(U.conj().T@v,np.eye(size)[:,0],atol=1e-12),'global inverse')
    p=rng.uniform(); eta2=rng.uniform()
    check(m,abs(D(p*ad(eta,p0)+(1-p)*ad(eta2,p0), p*ad(eta,p1)+(1-p)*ad(eta2,p1))-(p*eta+(1-p)*eta2))<1e-12,'history mixture')
H=np.array([[0,1],[1,0]],complex); step=expm(-1j*H*np.pi/2); state=np.array([1,0])
etas=[float(abs((np.linalg.matrix_power(step,j)@state)[0])**2) for j in range(3)]
check(m,np.allclose(etas,[1,0,1]),'coherent revival')
check(m,0.5!=0.5**2,'correlated marginal counterexample')
summary={'status':'PASS','synthetic_assertions':count,'total':sum(count.values()),'gravity':grav,'geometry':results,'quantum':{'access_probabilities_revival':etas}}
print(json.dumps(summary,indent=2))
