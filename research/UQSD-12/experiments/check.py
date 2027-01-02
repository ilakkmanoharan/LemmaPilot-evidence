import itertools, random
count=0
def check(condition):
 global count
 assert condition
 count+=1
for a,s,d,e,b in itertools.product(range(-3,4),repeat=5):
 check(((a+d+e+b)-a)-((s+d)-s)==e+b)
 if b==0: check(((a+d+e)-a)-((s+d)-s)==e)
print(f"{count} synthetic assertions passed")
