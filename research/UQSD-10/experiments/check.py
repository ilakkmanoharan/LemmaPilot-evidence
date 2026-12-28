import itertools, random
count=0
def check(condition):
 global count
 assert condition
 count+=1
rng=random.Random(10)
for _ in range(1000):
 x00,x01,x10,x11,y00,y01,y10,y11,z00,z01,z10,z11=[rng.randint(-100,100) for _ in range(12)]
 F=lambda a,b,c,d:a+b-c-d
 check((F(y10,z11,y11,z10)-F(y00,z01,y01,z00))-(F(x10,z11,x11,z01)-F(x00,z10,x01,z00))+(F(x01,y11,x11,y01)-F(x00,y10,x10,y00))==0)
print(f"{count} synthetic assertions passed")
