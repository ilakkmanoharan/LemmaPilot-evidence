import json
from itertools import product

def S(n): return n//2 if n%2==0 else (3*n+1)//2

def orbit(n,L):
    xs=[n]
    for _ in range(L): xs.append(S(xs[-1]))
    return xs

def bits(xs): return tuple(x%2 for x in xs[:-1])
counts={}
checks=0
for L in range(1,10):
    buckets={}
    for n in range(2**L):
        w=bits(orbit(n,L))
        assert w not in buckets
        buckets[w]=n
        checks+=1
    for n,wstart in enumerate(range(2**L)):
        x,y=wstart,wstart+3*2**L
        xx,yy=orbit(x,L),orbit(y,L)
        assert bits(xx)==bits(yy)
        o=sum(bits(xx)); assert 2**L*(yy[-1]-xx[-1])==3**o*(y-x)
        checks+=1
counts['prefix_and_affine_cases']=checks
checks=0
for n in range(0,101):
    L=6*(n+1); J=L+1
    assert 3**J*(n+1)<2**(L+J)
    assert max(orbit(n,J))<2**L
    checks+=1
counts['cutoff_seed_cases']=checks
checks=0
for q in range(1,21):
    for p in range(q+1):
        for r in range(q):
            pref=lambda j: (p*j+r)//q
            assert all(pref(j+q)-pref(j)==p for j in range(2*q))
            for L in range(1,2*q+1):
                factors={tuple(pref(i+j+1)-pref(i+j) for j in range(L)) for i in range(q)}
                assert len(factors)<=L+1
                checks+=1
counts['rational_phase_factor_cases']=checks
print(json.dumps({'result':'pass','cases':counts,'total':sum(counts.values())},indent=2))
