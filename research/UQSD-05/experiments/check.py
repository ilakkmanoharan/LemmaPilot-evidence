import itertools, random
count=0
def check(condition):
 global count
 assert condition
 count+=1
for p,q,k in itertools.product(range(-5,6),repeat=3):
 check((p-k)+(q+k)==p+q)
check(7-2!=0)
print(f"{count} synthetic assertions passed")
