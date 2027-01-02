"""Deterministic synthetic checks; no physical or observational data."""
import json
import itertools
from collections import deque
import numpy as np

rng = np.random.default_rng(103)
counts = {}
def check(name, condition):
    assert bool(condition), name
    counts[name] = counts.get(name, 0) + 1
def same(a, b):
    return np.allclose(a, b, atol=1e-12, rtol=1e-12)
def random_complex(n, m):
    return rng.normal(size=(n,m)) + 1j*rng.normal(size=(n,m))
def unitary(n):
    return np.linalg.qr(random_complex(n,n))[0]
def edge_gate(n, a, b):
    U = np.eye(n, dtype=complex)
    U[[a,b]] = U[[b,a]]
    return U
def path_from(adj, start, end):
    queue = deque([(start,[start])]); seen = {start}
    while queue:
        i,p = queue.popleft()
        if i == end: return p
        for j in np.flatnonzero(adj[:,i]):
            j = int(j)
            if j not in seen:
                queue.append((j,p+[j])); seen.add(j)
    return None

# Actual complex matrices and arbitrary (possibly entangled) pure states.
for m,n in itertools.product(range(1,5), repeat=2):
    for _ in range(20):
        A,B = random_complex(m,m),random_complex(n,n)
        I,J = np.eye(m),np.eye(n)
        L,R=np.kron(A,J),np.kron(I,B)
        check('left-right product', same(L@R,np.kron(A,B)))
        check('right-left product', same(R@L,np.kron(A,B)))
        check('commutator', same(L@R-R@L,0))
        U,W=unitary(m),unitary(n)
        Q=np.kron(U,W)
        check('tensor unitary',same(Q.conj().T@Q,np.eye(m*n)))
        psi=random_complex(m*n,1); psi/=np.linalg.norm(psi)
        X=np.kron(U,J)
        check('probability preserved',same(np.linalg.norm(X@psi)**2,1))
        check('remote observable fixed',same(X.conj().T@R@X,R))
        check('remote expectation fixed',same((X@psi).conj().T@R@(X@psi),psi.conj().T@R@psi))

# Exhaust every labelled simple undirected graph on 1..5 vertices.
# Reflective relation adds self loops. Test each ordered pair, including disconnected pairs.
max_transfer_error=0.0
graphs=0
connected=0
for n in range(1,6):
    edges=list(itertools.combinations(range(n),2))
    for mask in range(1<<len(edges)):
        graphs += 1
        adj=np.eye(n,dtype=bool)
        for bit,(a,b) in enumerate(edges):
            if mask>>bit&1: adj[a,b]=adj[b,a]=True
        d=np.full((n,n),n+1,dtype=int)
        for j,i in itertools.product(range(n),repeat=2):
            p=path_from(adj,j,i)
            if p is None:
                check('disconnected pair', i != j)
                continue
            d[i,j]=len(p)-1
            W=np.eye(n,dtype=complex)
            for a,b in zip(p,p[1:]):
                U=edge_gate(n,a,b)
                check('swap local',same(U[~adj],0))
                check('swap unitary',same(U.conj().T@U,np.eye(n)))
                W=U@W
            check('exact arrival amplitude',W[i,j]==1)
            check('arrival norm',same(W.conj().T@W,np.eye(n)))
            max_transfer_error=max(max_transfer_error,abs(W[i,j]-1))
        if np.all(d<=n):
            connected += 1
            check('distance reflexivity and separation',np.array_equal(d==0,np.eye(n,dtype=bool)))
            check('distance symmetry',np.array_equal(d,d.T))
            for k in range(n):
                check('triangle inequality',np.all(d<=d[:,k,None]+d[None,k,:]))
        # Random edge-supported complex two-mode mixing gates (not just swaps).
        W=np.eye(n,dtype=complex)
        active=[(a,b) for a,b in edges if adj[a,b]]
        for t in range(1,2*n+1):
            U=np.eye(n,dtype=complex)
            if active:
                a,b=active[int(rng.integers(len(active)))]
                U[np.ix_([a,b],[a,b])]=unitary(2)
            check('local complex gate',same(U[~adj],0))
            W=U@W
            outside=(d>t)|(d==n+1)
            # n+1 sentinel always means disconnected, even for t > n+1.
            check('outside causal cone',same(W[outside],0))
            check('circuit total probability',same(W.conj().T@W,np.eye(n)))

# Counterexamples: distance is not arrival time for a fixed evolution.
X=np.array([[0,1],[1,0]],complex); Z=np.diag([1,-1]).astype(complex)
check('overlapping operators may not commute',not same(X@Z-Z@X,0))
check('identity evolution never transfers',np.linalg.matrix_power(np.eye(2),10)[1,0]==0)
H=np.array([[1,1],[1,-1]],complex)/np.sqrt(2)
check('interference cancels reachable amplitude',same((H@H)[1,0],0))
# Bell state: local action changes correlations but cannot change the remote marginal.
bell=np.array([1,0,0,1],complex)/np.sqrt(2)
transformed=np.kron(X,np.eye(2))@bell
check('bell state changes globally',not same(bell,transformed))
check('bell remote reduced state unchanged',same(bell.reshape(2,2).conj().T@bell.reshape(2,2),
                                                transformed.reshape(2,2).conj().T@transformed.reshape(2,2)))
print(json.dumps({'seed':103,'numpy':np.__version__,'graphs_exhausted':graphs,
                  'connected_graphs':connected,'assertions':sum(counts.values()),
                  'max_swap_transfer_error':max_transfer_error,'checks':counts},indent=2))
