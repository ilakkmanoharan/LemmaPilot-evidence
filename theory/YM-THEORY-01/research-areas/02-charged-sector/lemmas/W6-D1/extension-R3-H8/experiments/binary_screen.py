"""Finite binary plaquette analogue; not an SU(2) simulation or kernel check."""
import itertools, json
from pathlib import Path
import numpy as np

PLAQUETTES=((0,1,2,3),(3,4,5,6),(6,7,8,9))
N=10
X=np.asarray(list(itertools.product((-1,1),repeat=N)))
pvals=np.array([X[:,p].prod(axis=1) for p in PLAQUETTES]).T
inc=np.zeros((N,N))
for p in PLAQUETTES:
    for i,j in itertools.permutations(p,2):inc[i,j]+=1
assert inc.max()<=6 and inc.sum(0).max()<=18
def weights(beta, signs):
    logw=beta*(pvals@signs); w=np.exp(logw-logw.max()); return w/w.sum()
def marginal(w,A,mask=None):
    if mask is None:mask=np.ones(len(X),bool)
    vals=X[mask][:,A]; codes=((vals+1)//2)@(2**np.arange(len(A)))
    w=w[mask]; return np.bincount(codes,weights=w,minlength=2**len(A))/w.sum()
def kl(p,q):
    a=p>0; return float(np.sum(p[a]*np.log(p[a]/q[a])))
counts={'observed':0,'conditional':0,'full':0,'distance':0}
slack={k:0. for k in counts}
def verify(k,v,b):
    counts[k]+=1; slack[k]=max(slack[k],v-b)
    assert v<=b+2e-12,(k,v,b)
for beta in (0.,.005,.025,.05):
    rho=18*beta
    for sign0 in ((1,1,1),(-1,1,-1)):
      P=weights(beta,np.array(sign0))
      for bits in itertools.product((0,1),repeat=3):
        Q=weights(beta,np.array(sign0)*(1-2*np.array(bits)))
        f=np.zeros(N)
        for flip,p in zip(bits,PLAQUETTES):
            if flip:f[list(p)]+=1
        d=np.linalg.solve(np.eye(N)-beta*inc,beta*f)
        assert np.max(abs(d-beta*f-beta*inc@d))<1e-12 and d.min()>=-1e-12
        ds=np.full(N,np.inf); ds[f>0]=0
        for _ in range(N):
            for i,j in zip(*np.nonzero(inc)):ds[j]=min(ds[j],1+ds[i])
        verify('full',kl(P,Q),48*beta**2*sum(bits)/(1-rho))
        for A in ((0,),(9,),(0,3,6,9),(9,6,3,0),(1,2,4,5,7,8),tuple(range(N))):
            val=kl(marginal(P,A),marginal(Q,A))
            verify('observed',val,12*beta*d[list(A)].sum())
            r=min(ds[list(A)])
            verify('distance',val,0 if np.isinf(r) else 72*beta**2*len(A)*rho**r/(1-rho))
            # All prefixes up to length three, including every value.
            for k,i in enumerate(A[:4]):
                prefix=A[:k]
                for z in itertools.product((-1,1),repeat=k):
                    mask=(X[:,prefix]==np.array(z)).all(1)
                    v=kl(marginal(P,(i,),mask),marginal(Q,(i,),mask))
                    verify('conditional',v,12*beta*d[i])
out={'scope':'synthetic binary plaquette analogue; floating-point enumeration, not SU(2), experiment, Lean or official checker','betas':[0,.005,.025,.05],'plaquettes':PLAQUETTES,'states':len(X),'counts':counts,'max_positive_excess':slack,'tolerance':2e-12,'result':'passed'}
dest=Path(__file__).parents[1]/'evidence'/'binary_screen.json'
dest.write_text(json.dumps(out,indent=2)+'\n')
print(json.dumps(out))
