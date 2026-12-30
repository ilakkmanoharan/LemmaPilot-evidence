"""Exact rational reversible finite-chain analog; not SU(2) Wilson data."""
from fractions import Fraction as F
from itertools import product
from collections import defaultdict
import json

def run(weights, off, max_b):
    n=len(weights); R=[i^1 for i in range(n)]
    pi=[F(w,sum(weights)) for w in weights]
    C=[[F(0) for _ in range(n)] for _ in range(n)]
    for i,j,c in off:
        C[i][j]=C[j][i]=F(c,100)
    for i in range(n):
        C[i][i]=pi[i]-sum(C[i])
    P=[[C[i][j]/pi[i] for j in range(n)] for i in range(n)]
    assert all(x>0 for row in P for x in row)
    assert all(sum(row)==1 for row in P)
    assert all(pi[i]*P[i][j]==pi[j]*P[j][i] and P[R[i]][R[j]]==P[i][j] for i,j in product(range(n),repeat=2))
    counts=[]; nonindependent=0
    for b in range(1,max_b+1):
        Q=defaultdict(F); tilted=[defaultdict(F) for _ in range(b)]
        moments=[F(0)]*(1<<b); sec=[F(0)]*b; avg_sq=F(0); joint_sq=F(0)
        paths=0
        for path in product(range(n),repeat=b+1):
            paths+=1; prob=pi[path[0]]; scores=[]
            for x,y in zip(path,path[1:]):
                prob*=P[x][y]
                scores.append(P[x][R[y]]/P[x][y])
            key=(path[0],path[-1]); Q[key]+=prob
            values=[F(1)]
            for f in scores: values += [a*f for a in values]
            for k,a in enumerate(values): moments[k]+=prob*a
            for j,f in enumerate(scores):
                sec[j]+=prob*f*f; tilted[j][key]+=prob*f
            avg_sq+=prob*(sum(scores)/b-1)**2
            if b>=2: joint_sq+=prob*scores[0]**2*scores[1]**2
        assert all(x==1 for x in moments)
        assert len(set(sec))==1
        v=sec[0]-1
        assert avg_sq==v/b
        Qg={k:Q[k[0],R[k[1]]] for k in Q}
        for j in range(b): assert tilted[j]==Qg
        chi=sum((Qg[k]-Q[k])**2/Q[k] for k in Q)
        rev=sum((Qg[k]-Q[k])**2/Qg[k] for k in Q)
        assert chi==rev and chi<=v/b
        M={k:(Q[k]+Qg[k])/2 for k in Q}
        for law in (Q,Qg):
            inv=sum(M[k]**2/law[k] for k in Q)
            assert inv<=1+v/(2*b)
            assert inv==1+chi/4
        if b>=2 and joint_sq!=sec[0]*sec[1]: nonindependent+=1
        counts.append(dict(cuts=b,paths=paths,mixed_moment_checks=len(moments),endpoint_cut_equalities=b*len(Q),variance=str(v),chi_square=str(chi),bound=str(v/b)))
    return dict(states=n,cases=counts,nonindependent_squared_score_cases=nonindependent)

results=[run([1,1,4,4],[(0,1,2),(0,2,1),(1,3,1),(0,3,2),(1,2,2),(2,3,3)],5),
         run([2,2,3,3],[(0,1,4),(0,2,3),(1,3,3),(0,3,1),(1,2,1),(2,3,8)],5)]
print(json.dumps(dict(scope="exact rational finite reversible transfer analog; no Wilson simulation",results=results),indent=2,sort_keys=True))
