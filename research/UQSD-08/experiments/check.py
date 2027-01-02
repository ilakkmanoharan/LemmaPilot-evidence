import itertools, random
count=0
def check(condition):
 global count
 assert condition
 count+=1
for k in range(-50,51):
 for a in range(-5,6):
  f=lambda x:a*x*x+x**3+2
  S=lambda x:f(x)+f(-x)-2*f(0)
  check(S(-k)==S(k))
  g=lambda x:a*x+x**3
  check(g(k)+g(-k)-2*g(0)==0)
print(f"{count} synthetic assertions passed")
