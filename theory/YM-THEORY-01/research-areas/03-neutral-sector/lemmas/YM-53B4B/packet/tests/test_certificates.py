from fractions import Fraction as F
import unittest

class TestQuadraticLeakage(unittest.TestCase):
    def test_pivot_grid(self):
        for g in [F(1,8),F(1,4),F(1,2)]:
            for r in [F(1,2),F(3,4),F(7,8)]:
                if g > r: continue
                d=r-g
                for e in [F(0),F(1,16),F(1,8),F(1,4)]:
                    q=r+e*e/g
                    self.assertGreaterEqual((q-r)*(q-d)-e*e,0)
    def test_harmonic_square_budget(self):
        g=F(1,2); q0=F(3,4)
        for J in (1,10,100,400):
            s=sum((F(1,4*(j+1))**2 for j in range(1,J+1)),F(0))
            self.assertLessEqual(s,F(1,16))
            self.assertLessEqual(q0+s/g,F(7,8))
    def test_zero_margin_linear_increment(self):
        r=F(1,2); e=F(1,16)
        self.assertEqual((r+e-r)*(r+e-r),e*e)
        self.assertGreater(e,e*e)
    def test_strict_slack(self):
        g=F(1,2); q=F(3,4); s=F(1,16)
        self.assertLess(g*q+s,g)

if __name__=='__main__': unittest.main()
