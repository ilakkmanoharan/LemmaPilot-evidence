import itertools, random
count=0
def check(condition):
 global count
 assert condition
 count+=1
for x,y,z in itertools.product(range(-5,6),repeat=3):
 check(abs(x-z)<=abs(x-y)+abs(y-z)); check(abs(x-y)==abs(y-x)); check((abs(x-y)==0)==(x==y)); check(abs(x-y)>=0)
print(f"{count} synthetic assertions passed")
