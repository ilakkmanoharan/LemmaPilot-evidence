from math import comb
from fractions import Fraction as F
import json

def step(n): return n//2 if n%2==0 else (3*n+1)//2
rows=[];checks=0
for m in (1,2,3,4):
    k=7*m; C=sum(comb(k,i) for i in range(4*m+1,k+1))
    B=F(823543,884736)**m
    assert F(C,2**k)<=B
    survivors=0
    for n in range(4,32768):
        x=n;o=0
        for j in range(k):
            o+=x%2;x=step(x)
            if x<n:break
        else:
            assert o>4*m
            survivors+=1
        checks+=1
    rows.append(dict(m=m,k=k,admissible_words=C,density=float(F(C,2**k)),tilted_bound=float(B),observed_survivors=survivors))
print(json.dumps(dict(checks=checks,rows=rows),indent=2))
