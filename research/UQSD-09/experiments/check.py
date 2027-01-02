import itertools, random
count=0
def check(condition):
 global count
 assert condition
 count+=1
rng=random.Random(9)
for _ in range(1000):
 a,b,c,d,p,q,r,s=[rng.randint(-100,100) for _ in range(8)]
 F=lambda a,b,c,d:a+b-c-d
 check(F(a+q-p,b+r-q,c+r-s,d+s-p)==F(a,b,c,d)); check(F(q-p,r-q,r-s,s-p)==0)
print(f"{count} synthetic assertions passed")
