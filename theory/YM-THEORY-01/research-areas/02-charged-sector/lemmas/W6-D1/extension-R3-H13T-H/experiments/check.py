"""Exact finite rational synthetic group-equivariant kernels, not Wilson data."""
from fractions import Fraction as F
from itertools import product
from random import Random
import json

def sign(c,t): return (-1)**((c&t).bit_count()%2)
def matmul(A,B):
    n=len(A); return [[sum(A[i][k]*B[k][j] for k in range(n)) for j in range(n)] for i in range(n)]
def mpow(A,m):
    n=len(A); B=[[F(i==j) for j in range(n)] for i in range(n)]
    for _ in range(m): B=matmul(B,A)
    return B
def direct(W,m):
    n=len(W); q=len(W[0][0]); D=W
    for _ in range(1,m):
        D=[[[sum(D[i][k][s]*W[k][j][t^s] for k in range(n) for s in range(q)) for t in range(q)] for j in range(n)] for i in range(n)]
    return D
def fourier(W,c):
    n=len(W); q=len(W[0][0])
    return [[sum(sign(c,t)*W[i][j][t] for t in range(q)) for j in range(n)] for i in range(n)]
def check():
    rng=Random(20261230); counts=dict(kernels=0,character_entries=0,bridge_entries=0,tail_bounds=0,posterior_prefixes=0)
    for r in (1,2,3):
      q=1<<r; n=3
      for _ in range(8):
        # Symmetric positive transition weights before row normalization. The
        # resulting kernel is reversible, with invariant group-uniform measure.
        raw=[[[F(0)]*q for j in range(n)] for i in range(n)]
        for i in range(n):
          for j in range(i,n):
            a=[F(rng.randrange(1,15)) for t in range(q)]
            raw[i][j]=a; raw[j][i]=a[:]
        W=[[[a/sum(v for row in raw[i] for v in row) for a in raw[i][j]] for j in range(n)] for i in range(n)]
        C=[fourier(W,c) for c in range(q)]; H=C[0]
        rho=[max(abs(C[c][i][j])/H[i][j] for i in range(n) for j in range(n)) for c in range(q)]
        counts['kernels']+=1
        for m in (1,2,3,4):
          D=direct(W,m); powers=[mpow(A,m) for A in C]; neutral=powers[0]
          for c in range(q):
            actual=fourier(D,c)
            assert actual==powers[c]
            major=mpow([[abs(x) for x in row] for row in C[c]],m)
            for i,j in product(range(n),repeat=2):
              assert abs(actual[i][j])<=major[i][j]<=rho[c]**m*neutral[i][j]
              counts['character_entries']+=1
              if c==0: continue
              # Explicit neutral bridge paths, exact rational expectations.
              mass=F(0); prod=F(0); bad=F(0); eta=F(1,2); cutoff=(m+1)//2
              for mid in product(range(n),repeat=m-1):
                path=(i,)+mid+(j,); w=F(1); z=F(1); good=0
                for x,y in zip(path,path[1:]):
                  w*=H[x][y]; ratio=abs(C[c][x][y])/H[x][y]; z*=ratio
                  good+=ratio<=1-eta
                mass+=w; prod+=w*z
                if good<cutoff: bad+=w
              assert mass==neutral[i][j] and prod==major[i][j]
              assert prod/mass <= bad/mass+(1-eta)**cutoff
              counts['bridge_entries']+=1; counts['tail_bounds']+=1
          for i,j in product(range(n),repeat=2):
            p=[x/neutral[i][j] for x in D[i][j]]
            assert sum(p)==1
            for length in range(1,r+1):
              mask=(1<<(length-1))-1; bit=1<<(length-1)
              A=sum(rho[c]**m for c in range(1,mask+1))
              B=sum(rho[c]**m for c in range(bit,2*bit))
              for prefix in range(bit):
                a=sum(p[t] for t in range(q) if t&(mask|bit)==prefix)
                b=sum(p[t] for t in range(q) if t&(mask|bit)==prefix+bit)
                d=abs(a-b)/(a+b)
                # Character inversion: denominator and numerator, scaled.
                den=sum(sign(c,prefix)*powers[c][i][j]/neutral[i][j] for c in range(mask+1))
                num=sum(sign(c,prefix)*powers[c][i][j]/neutral[i][j] for c in range(bit,2*bit))
                assert den==(a+b)*bit and num==(a-b)*bit
                if A<1: assert d*(1-A)<=B
                counts['posterior_prefixes']+=1
    # Sharp one-state binary example: no cancellation, rho^m attained.
    K=F(7,3); W=[[[K/(K+1),1/(K+1)]]]; rho=(K-1)/(K+1)
    for m in range(1,8):
      D=direct(W,m)[0][0]; assert abs(D[0]-D[1])/sum(D)==rho**m
    return dict(**counts,sharp_binary_powers=7,verdict='PASS',scope='synthetic finite rational kernels, not Wilson SU(2) Haar or empirical data')
if __name__=="__main__": print(json.dumps(check(),indent=2))
