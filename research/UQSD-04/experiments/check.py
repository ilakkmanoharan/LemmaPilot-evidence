import itertools, random
count=0
def check(condition):
 global count
 assert condition
 count+=1
for r,s,a,b in itertools.product([0,1],[0,1],range(-5,6),range(-5,6)):
 cross=sum((a if r==t else 0)*(b if s==t else 0) for t in (0,1))
 check(cross==(a*b if r==s else 0))
print(f"{count} synthetic assertions passed")
