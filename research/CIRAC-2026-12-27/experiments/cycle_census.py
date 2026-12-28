"""Exact finite census of all positive odd-step cycles with k <= K."""
from itertools import combinations
import json, sys

def words(k, A):
    if k == 1:
        yield (A,)
        return
    for cuts in combinations(range(1, A), k-1):
        yield tuple(b-a for a,b in zip((0,)+cuts,cuts+(A,)))

def candidate(word):
    k, A = len(word), sum(word)
    D = (1 << A)-3**k
    if D <= 0:
        return None
    C, s = 0, 0
    for i,a in enumerate(word):
        C += 3**(k-1-i)*(1 << s)
        s += a
    if C%D:
        return None
    n = C//D
    if n <= 0 or not n%2:
        return None
    x = n
    for a in word:
        y = 3*x+1
        if y%(1<<a):
            return None
        x = y>>a
        if not x%2:
            return None
    assert x == n
    return n

def census(K):
    out=[]
    for k in range(1,K+1):
        count=0; positive=[]
        for A in range(k,2*k+1):
            if 2**A<=3**k: continue
            for word in words(k,A):
                count+=1
                n=candidate(word)
                if n is not None: positive.append([n,list(word)])
        assert positive==[[1,[2]*k]], (k,positive)
        out.append({"odd_steps":k,"words":count,"positive_cycles":positive})
    return out

if __name__=="__main__":
    out=census(int(sys.argv[1]) if len(sys.argv)>1 else 10)
    print(json.dumps({"total":sum(r["words"] for r in out),"rows":out},indent=2))
