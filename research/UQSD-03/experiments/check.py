import itertools, random
count=0
def check(condition):
 global count
 assert condition
 count+=1
for a in range(-100,101):
 check((a-a,0,0)==(0,0,0))
 if a: check((0,a,-a)!=(0,0,0))
print(f"{count} synthetic assertions passed")
