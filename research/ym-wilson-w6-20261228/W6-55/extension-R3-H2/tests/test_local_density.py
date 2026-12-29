import itertools
import unittest
from fractions import Fraction as Q

class TestLocalDensity(unittest.TestCase):
    def test_timelike_difference(self):
        count=0
        for t,x,y,z in itertools.product(range(-3,4),repeat=4):
            T=abs(t)+abs(x)+abs(y)+abs(z)+1
            self.assertGreater(T,0)
            self.assertGreater(t+T,0)
            self.assertGreater((t+T)**2,x*x+y*y+z*z)
            self.assertEqual((t+T-T,x,y,z),(t,x,y,z))
            count+=1
        print("exact timelike decompositions",count)
    def test_cone_pairing(self):
        count=0
        for x,y,z in itertools.product(range(-2,3),repeat=3):
            p=(abs(x)+abs(y)+abs(z),x,y,z)
            for a,b,c in itertools.product(range(-1,2),repeat=3):
                d=(abs(a)+abs(b)+abs(c)+1,a,b,c)
                self.assertGreaterEqual(sum(i*j for i,j in zip(p,d)),0)
                count+=1
        print("exact future-cone pairings",count)
    def test_polarization_nonhermitian(self):
        # Integer Gaussian arithmetic is exact here (small integers).
        mat=((1+2j,3-1j),(2+4j,-1j))
        def B(w,v):
            return sum(w[i].conjugate()*mat[i][j]*v[j] for i,j in itertools.product(range(2),repeat=2))
        def add(w,v,k):
            return tuple(a+k*b for a,b in zip(w,v))
        vec=list(itertools.product([-1,0,1,1j,-1j],repeat=2))
        count=0
        for w,v in itertools.product(vec,repeat=2):
            a,b,c,d=(add(w,v,k) for k in (1,-1,1j,-1j))
            self.assertEqual(B(a,a)-B(b,b)-1j*B(c,c)+1j*B(d,d),4*B(w,v))
            count+=1
        print("exact non-Hermitian polarizations",count)
    def test_rectangular_extension_bookkeeping(self):
        # Tests only bookkeeping after abstract line uniqueness; not analytic uniqueness.
        grid=range(-5,6)
        zero={(0,0)}
        zero.update((t,0) for t in grid)
        zero.update((t,s) for t in grid for s in grid if (t,0) in zero)
        self.assertEqual(len(zero),121)
        self.assertIn((1,-1),zero)
        print("finite bookkeeping cells",len(zero))
if __name__=="__main__":
    unittest.main(verbosity=2)
