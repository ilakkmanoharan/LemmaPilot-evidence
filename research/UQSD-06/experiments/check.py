import itertools, random
count=0
def check(condition):
 global count
 assert condition
 count+=1
for a,b,x in itertools.product(range(-5,6),repeat=3):
 u=lambda y:a*y+b
 check(u(x-1)-2*u(x)+u(x+1)==0)
print(f"{count} synthetic assertions passed")
