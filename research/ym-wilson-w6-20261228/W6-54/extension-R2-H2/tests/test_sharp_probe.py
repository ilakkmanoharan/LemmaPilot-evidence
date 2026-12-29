"""Exact rational regression tests. No spectral/kernel or physical experiment."""
from fractions import Fraction as Q
import unittest

def unit(t):
    return 2*t/(1+t*t), (1-t*t)/(1+t*t)

def choices(n):
    return sorted(set(unit(Q(i,n)) for i in range(n+1)))

class TestSharpProbe(unittest.TestCase):
    def test_equality_families(self):
        pairs = choices(24)
        count=0
        for b,d in pairs:
            for r,s in pairs:
                if not b<r: continue
                u,v=r*d-s*b,r*b+s*d
                self.assertGreater(u,0)
                self.assertEqual(u*u+v*v,1)
                self.assertEqual(u*d+v*b,r)
                self.assertGreaterEqual(u,r-b)
                if b>0: self.assertGreater(u,r-b)
                count+=1
        print("equality families",count)
    def test_general_unit_disk(self):
        pairs=choices(12)
        count=0
        for u,v in pairs:
            for y0,x0 in pairs:
                for scale in (Q(0),Q(1,4),Q(1,2),Q(3,4),Q(1)):
                    x,y=scale*x0,scale*y0
                    for b,d in pairs:
                        if y>b: continue
                        for r,s in pairs:
                            if not b<r<=u*x+v*y: continue
                            self.assertGreaterEqual(u,r*d-b*s)
                            count+=1
        self.assertGreater(count,0)
        print("feasible rational unit-disk cases",count)
    def test_window_design(self):
        count=0
        for r,s in choices(25):
            for u,v in choices(25):
                if not 0<u<r: continue
                b=r*v-s*u
                d=r*u+s*v
                self.assertGreater(b,0)
                self.assertEqual(b*b+d*d,1)
                self.assertEqual(r*d-s*b,u)
                count+=1
        print("exact window identities",count)
    def test_limit_endpoints_and_example(self):
        self.assertEqual((Q(4,5)*Q(4,5)-Q(3,5)*Q(3,5))**2,Q(49,625))
        self.assertEqual((Q(4,5)-Q(3,5))**2,Q(1,25))
        for r,s in choices(12):
            self.assertEqual(r*1-Q(0)*s,r)
            self.assertEqual(r*s-r*s,0)
    def test_two_dimensional_energy(self):
        count=0
        a,L,B=Q(1,100),Q(4),Q(2)
        for b,d in choices(15):
            for eps in (Q(1,100),Q(1,20),Q(1,5)):
                q=B*B*b*b*(1+eps)
                M=q*L
                high=a*L*(1+eps)
                self.assertTrue(a*L<high<=1)
                self.assertEqual(high*(B*b)**2,M*a)
                self.assertEqual((B*d)**2+(B*b)**2,B*B)
                count+=1
        print("two-dimensional energy identities",count)
if __name__ == "__main__":
    unittest.main(verbosity=2)
