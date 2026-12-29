"""Deterministic exact GF(2) cubical-cochain checks; synthetic, not Wilson samples."""
from itertools import combinations, product
import random, json
from pathlib import Path

def complex_data(lengths):
    d=len(lengths); sites=list(product(*(range(L) for L in lengths)))
    cells=[[(x,I) for I in combinations(range(d),k) for x in sites] for k in range(d+1)]
    index=[{cell:i for i,cell in enumerate(level)} for level in cells]
    def shift(x,i):
        y=list(x); y[i]=(y[i]+1)%lengths[i]; return tuple(y)
    # Rows of coboundary: each output cell has exactly 2(k+1) faces.
    delta=[]
    for k in range(d):
        rows=[]
        for x,I in cells[k+1]:
            mask=0
            for i in I:
                J=tuple(j for j in I if j!=i)
                mask ^= 1<<index[k][(x,J)]
                mask ^= 1<<index[k][(shift(x,i),J)]
            rows.append(mask)
        delta.append(rows)
    def apply(rows,v):
        return sum(((m&v).bit_count()%2)<<i for i,m in enumerate(rows))
    def rank(rows):
        piv={}
        for r in rows:
            while r:
                i=r.bit_length()-1
                if i in piv:r^=piv[i]
                else:piv[i]=r;break
        return len(piv)
    ori=list(combinations(range(d),2))
    sheets=[sum(1<<index[2][(x,I)] for x in sites if x[I[0]]==0 and x[I[1]]==0) for I in ori]
    planes=[]
    for I in ori:
        other=[j for j in range(d) if j not in I]
        masks=[]
        for z in product(*(range(lengths[j]) for j in other)):
            masks.append(sum(1<<index[2][(x,I)] for x in sites if tuple(x[j] for j in other)==z))
        planes.append(masks)
    # Verify the generator basis of the degree-two kernel modulo boundaries
    ranks=[rank(rows) for rows in delta]
    h2=len(cells[2])-ranks[1]-(ranks[2] if d>=3 else 0)
    assert h2==len(ori)
    for k in range(d-1):
        for mask in delta[k+1]:
            result=0
            for j,row in enumerate(delta[k]):
                if (mask>>j)&1:result ^= row
            assert result==0
    for i,s in enumerate(sheets):
        if d>=3:assert apply(delta[2],s)==0
        for j,masks in enumerate(planes):
            assert all((s&m).bit_count()%2==int(i==j) for m in masks)
    # Every coordinate plane annihilates coboundaries (check on basis).
    for masks in planes:
        for mask in masks:
            total=0
            for j,row in enumerate(delta[1]):
                if (mask>>j)&1:total^=row
            assert total==0
    rng=random.Random(20261229+d); sample=0
    for bits in range(1<<len(ori)):
        representative=0;cost=0
        for i,s in enumerate(sheets):
            if (bits>>i)&1:representative^=s;cost+=len(planes[i])
        assert representative.bit_count()==cost
        for _ in range(8):
            transformed=representative^apply(delta[1],rng.getrandbits(len(cells[1])))
            assert transformed.bit_count()>=cost
            if d>=3:assert apply(delta[2],transformed)==0
            for i,masks in enumerate(planes):
                assert all((transformed&m).bit_count()%2==((bits>>i)&1) for m in masks)
            sample+=1
    return dict(lengths=lengths,cell_counts=list(map(len,cells)),ranks=ranks,h2=h2,flux_patterns=1<<len(ori),sampled_center_transports=sample,plane_count=sum(map(len,planes)),minimum_sheet_weights=list(map(int.bit_count,sheets)))

if __name__=="__main__":
    result={"schema":"synthetic-exact-f2-v1","scope":"Finite bitset ranks and sampled edge-sign transports; no SU(2) Gibbs simulation, no kernel proof.","instances":[complex_data(L) for L in [(3,4),(3,3,3),(3,3,3,3),(3,3,4,3)]]}
    print(json.dumps(result,indent=2))
