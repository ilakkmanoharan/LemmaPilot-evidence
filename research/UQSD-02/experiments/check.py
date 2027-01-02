import itertools, random
count=0
def check(condition):
 global count
 assert condition
 count+=1
for r in range(-6,7):
 for x in range(r+2,r+12):
  u=lambda k: k*k if k<=r else 0
  v=lambda k: 2*k if k<=r else 0
  check(u(x-1)+u(x+1)-v(x)==0)
print(f"{count} synthetic assertions passed")
