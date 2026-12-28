import itertools, random
count=0
def check(condition):
 global count
 assert condition
 count+=1
for a,b in itertools.product([False,True],repeat=2):
 R=lambda a,b:(a,a^b)
 check(R(*R(a,b))==(a,b)); check(R(a,False)==(a,a))
print(f"{count} synthetic assertions passed")
