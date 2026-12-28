import json
def step(n):return n//2 if n%2==0 else (3*n+1)//2
checks=0;certs=0;examples=[]
for n in range(2,4097):
    for j in (0,1,3,7):
        x=n;A=1;B=0;D=1
        for _ in range(j):
            p=x%2;A*=3 if p else 1;B=(3*B+D) if p else B;D*=2;x=step(x)
        assert D*x==A*n+B
        H=(x+n-1)//n
        y=x;c=1;f=0;e=1
        for ell in range(1,17):
            p=y%2;c*=3 if p else 1;f=3*f+e if p else f;e*=2;y=step(y)
            assert D*e*y==c*A*n+c*B+D*f
            if e>c*H and f<(e-c*H)*n:
                assert y<n
                certs+=1
                if len(examples)<5:examples.append(dict(n=n,prefix=j,suffix=ell,H=H,y=y))
            checks+=1
print(json.dumps(dict(checks=checks,certificates=certs,examples=examples),indent=2))
