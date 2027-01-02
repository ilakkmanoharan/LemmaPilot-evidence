from fractions import Fraction
import json
checks=0
for m in range(2,9):
    assert Fraction(8-m,32) <= Fraction(1,4)
    assert 112*(m-1)<=784
    checks+=2
# Nondecreasing size sequences, with 7 transitions and initial size >= 2.
from itertools import combinations_with_replacement
count=0
for seq in combinations_with_replacement(range(2,9),8):
    assert any(seq[j]==seq[j+1] for j in range(7))
    count+=1
checks+=count
print(json.dumps({"status":"pass","checks":checks,"size_sequences":count,"gap":str(Fraction(1,28*32**6)),"decimal_gap":float(Fraction(1,28*32**6))}))
