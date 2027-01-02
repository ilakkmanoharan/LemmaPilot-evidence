"""Exact integer prefix clearance; finite evidence only."""
import json
import math
import argparse

def T(n):
    return n//2 if n%2 == 0 else (3*n+1)//2

def first_descent(n, cap):
    x=n
    peak=n
    seen={n}
    for k in range(1,cap+1):
        x=T(x)
        if x<n:
            return k,peak,"descent"
        peak=max(peak,x)
        if x in seen:
            return k,peak,"repeat"
        seen.add(x)
    return cap,peak,"timeout"

def run(max_L=20,cap=4096):
    records=[]
    failures=[]
    maxd=maxwidth=0
    seed_d=seed_width=0
    for n in range(2,2**max_L):
        d,p,kind=first_descent(n,cap)
        if kind!="descent":
            failures.append([n,d,kind])
        if kind=="descent" and d>maxd:
            maxd,seed_d=d,n
        if p-n>maxwidth:
            maxwidth,seed_width=p-n,n
        if (n+1)&n==0:
            L=(n+1).bit_length()-1
            h=0
            while (2**(h+1))*n<=3**L-1:
                h+=1
            assert first_descent(n,cap)[0]>L+h or kind!="descent"
            records.append({"L":L,"exclusive_cutoff":n+1,"seed_count":n-1,
              "D_L_if_all_clear":maxd if not failures else None,
              "argmax_d":seed_d,"max_pre_descent_width":maxwidth,"argmax_width":seed_width,
              "odd_seed":n,"odd_seed_lower_bound":L+h+1,"odd_seed_first_descent":d if kind=="descent" else None})
    return {"map":"shortcut","cap":cap,"max_L":max_L,"seed_count":2**max_L-2,"failures":failures,"records":records}

if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--max-L",type=int,default=20)
    ap.add_argument("--cap",type=int,default=4096)
    a=ap.parse_args()
    print(json.dumps(run(a.max_L,a.cap),indent=2))
