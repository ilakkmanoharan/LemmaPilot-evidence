#!/usr/bin/env python3
"""Exact rational algebra/finite graph regression; no physical Wilson data."""
from fractions import Fraction as F
from itertools import product
from collections import defaultdict, deque
import json

def mean(w, x):
    return sum((a*b for a,b in zip(w,x)),F(0))/sum(w)
def cov(w,x,y):
    return mean(w,[a*b for a,b in zip(x,y)])-mean(w,x)*mean(w,y)
counts=defaultdict(int)
# Exact normalized-weight differentiation via quotient rule.
for n in range(2,9):
    for k in range(1,17):
        w=[F(1+(i*k+i*i)%17,1+i%3) for i in range(n)]
        x=[F(((i+1)*k)%11-5,5) for i in range(n)]
        y=[F((i*i+k*i)%13-6,6) for i in range(n)]
        beta=F(k,17)
        dw=[-2*beta*a*b for a,b in zip(w,y)]
        derivative=(sum(a*b for a,b in zip(dw,x))*sum(w)-sum(a*b for a,b in zip(w,x))*sum(dw))/sum(w)**2
        assert derivative == -2*beta*cov(w,x,y)
        counts['normalized_weight_derivatives']+=1
# Exact uniform sector pairwise variance and 8 beta^4 coefficient.
for m in (2,4,8,16):
    for k in range(1,25):
        beta=F(k,29)
        u=[F((i*i*k+3*i)%31-15,7) for i in range(m)]
        J=[(u[t^v]-u[t])/(4*beta**2) for t in range(m) for v in range(m)]
        mu=sum(u)/m
        V=sum((v-mu)**2 for v in u)/m
        assert V==8*beta**4*sum(j*j for j in J)/m**2
        counts['sector_response_variances']+=1
# A genuine finite hypercubic combinatorial interaction graph.
for L in (3,4):
    b=6
    dims=(L,L,L,b+1)
    def step(x,d): 
        y=list(x);y[d]+=1
        if d<3:y[d]%=L
        return tuple(y)
    plaq=[]
    for x in product(*(range(n) for n in dims)):
        for i in range(4):
            for j in range(i+1,4):
                if j==3 and x[3]==b: continue
                plaq.append(((x,i),(step(x,i),j),(step(x,j),i),(x,j)))
    nbr=defaultdict(lambda:defaultdict(int))
    for p in plaq:
        assert len(set(p))==4
        for i,j in product(p,p):
            if i!=j:nbr[i][j]+=1
    assert max(sum(v.values()) for v in nbr.values())==18
    upper=lambda i:i[0][3]+(i[1]==3)
    assert all(abs(upper(i)-upper(j))<=1 for i in nbr for j in nbr[i])
    changed=[i for i in nbr if i[1]==0 and i[0][0]==L-1 and i[0][3]==b]
    mid=[p for p in plaq if any(i[1]==3 and i[0][3]==2 for i in p)
         and any(i[1]==0 and i[0][0]==L-1 for i in p)]
    dist={i:0 for i in changed}; todo=deque(changed)
    while todo:
        i=todo.popleft()
        for j in nbr[i]:
            if j not in dist:dist[j]=dist[i]+1;todo.append(j)
    assert len(mid)==L*L
    assert min(dist[i] for p in mid for i in p)>=b-3
    counts['four_dimensional_geometries']+=1
    counts['plaquette_incidences']+=len(plaq)
# Exact row-power decay (finite path graph, no measure inference).
for n in (3,5,8,12):
    for q in (F(1,5),F(1,2),F(9,10)):
        C=[[q/2 if abs(i-j)==1 else F(0) for j in range(n)] for i in range(n)]
        P=[[F(int(i==j)) for j in range(n)] for i in range(n)]
        for k in range(10):
            for i,j in product(range(n),repeat=2):
                assert P[i][j]>=0 and P[i][j]<=q**k
                if abs(i-j)>k:assert P[i][j]==0
                counts['row_power_entries']+=1
            assert all(sum(row)<=q**k for row in P)
            P=[[sum(P[i][l]*C[l][j] for l in range(n)) for j in range(n)] for i in range(n)]
for den in (3,7,12):
    for i,j,k in product(range(den+1),repeat=3):
        if i>j:continue
        A,alpha,K=F(i,den),F(j,den),F(k,den)
        assert A*K/(4+A)<=alpha*K/(4+alpha)
        counts['overlap_gap_monotonicity']+=1
print(json.dumps({'scope':'exact rational identities and synthetic/actual combinatorial lattice geometry only; no SU(2) integration or physical weak-coupling measurement','counts':dict(counts)},sort_keys=True,indent=2))
