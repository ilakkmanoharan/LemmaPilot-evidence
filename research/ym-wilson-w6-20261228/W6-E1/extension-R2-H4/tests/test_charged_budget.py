"""Exact synthetic rational checks. Not a kernel check or physical simulation."""
from fractions import Fraction as F
from itertools import product
import unittest

def moments(a, x, y, c0=F(1), c1=F(0)):
    den = a*x*x + (1-a)*y*y
    assert den > 0
    alpha = a*c0 + (1-a)*c1
    e = (a*c0*x*x + (1-a)*c1*y*y)/den
    v = 1 - (a*x + (1-a)*y)**2/den
    return alpha, e, v

def bnd(a, k, z):
    assert z*z == k*(1-a) and k > 0 and z >= 0
    return a*k/(1+k+2*z)

class ChargedBudgetTests(unittest.TestCase):
    def test_exact_given_witness(self):
        a,e,v = moments(F(3,4), F(1), F(5))
        self.assertEqual((a,e,v), (F(3,4), F(3,28), F(3,7)))
        self.assertEqual(bnd(a,F(1,4),F(1,4)), F(3,28))

    def test_sharp_family(self):
        ps = [F(i,10) for i in range(1,10)]
        qs = [F(j,10) for j in range(1,11)]
        for p,q in product(ps,qs):
            a,k=1-p*p,q*q
            alpha,e,v=moments(a,F(1),1+1/(p*q))
            self.assertEqual(alpha,a)
            self.assertEqual(e,k*v)
            self.assertEqual(e,bnd(a,k,p*q))

    def test_ordinary_two_atom_grid(self):
        count=0
        for p,q,x,y in product([F(i,8) for i in range(1,8)],
                               [F(i,8) for i in range(1,9)],
                               range(8),range(8)):
            if x==y==0:
                continue
            a,k=1-p*p,q*q
            alpha,e,v=moments(a,F(x),F(y))
            self.assertGreaterEqual(max(e,k*v),bnd(alpha,k,p*q))
            self.assertGreater(bnd(alpha,k,p*q),a*k/((1+q)**2+a))
            count+=1
        self.assertEqual(count,3528)

    def test_fractional_density(self):
        for p,q,x,y in product([F(i,5) for i in range(1,5)],
                               [F(i,5) for i in range(1,6)],
                               range(4),range(4)):
            if x==y==0:
                continue
            a,k=1-p*p,q*q
            alpha,e,v=moments(F(2,3),F(x),F(y),a,a)
            self.assertEqual(e,a)
            self.assertGreaterEqual(max(e,k*v),bnd(alpha,k,p*q))

    def test_full_common_mass(self):
        alpha,e,v=moments(F(1,3),F(2),F(5),F(1),F(1))
        self.assertEqual((alpha,e),(F(1),F(1)))
        self.assertGreaterEqual(max(e,v),1)

if __name__=='__main__':
    unittest.main()
