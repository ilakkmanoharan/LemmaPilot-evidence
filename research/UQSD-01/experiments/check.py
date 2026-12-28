import itertools, random
count=0
def check(condition):
 global count
 assert condition
 count+=1
for i,j in itertools.permutations(range(4),2):
 for x,y in itertools.product(range(-2,3),repeat=2):
  s=[0,1,2,3]; a=s.copy(); b=s.copy(); a[i]=x; a[j]=y; b[j]=y; b[i]=x
  check(a==b)
print(f"{count} synthetic assertions passed")
