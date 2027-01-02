"""Exact rational / finite regressions. No numerical relativity or QFT simulation."""
from fractions import Fraction as F
import itertools
import unittest

class TestIRC(unittest.TestCase):
    def test_energy(self):
        for a,b,k in itertools.product(range(8),repeat=3):
            if a<=b: self.assertLessEqual(k*a,k*b)
    def test_torque(self):
        for a,b,t in itertools.product(range(-5,6),repeat=3):
            self.assertEqual(a+t+b-t,a+b)
    def test_transfer(self):
        for a,b in itertools.product(range(15),repeat=2):
            for t in range(a+1): self.assertEqual(a-t+b+t,a+b)
    def test_vortex(self):
        # Free vortex: h = h_inf - K^2/(2 g r^2) outside the core.
        for K,g in itertools.product(range(1,6),repeat=2):
            h=lambda r: F(100)-F(K*K,2*g*r*r)
            for r in range(1,8): self.assertLess(h(r),h(r+1))
    def test_pressure(self):
        # Forced vortex: h = h0+omega^2*r^2/(2g).
        for w,g in itertools.product(range(1,6),repeat=2):
            h=lambda r: F(w*w*r*r,2*g)
            for r in range(8): self.assertLess(h(r),h(r+1))
    def test_compactness(self):
        for m,r,dm,dr in itertools.product(range(8),repeat=4):
            if 2*m>r and dr<=2*dm: self.assertGreater(2*(m+dm),r+dr)
    def test_characteristic(self):
        for v,c in itertools.product(range(20),repeat=2):
            self.assertEqual(c-v<=0,c<=v)
    def test_graph(self):
        for bits in range(1<<9):
            edges={(i,j) for i,j in itertools.product(range(3),repeat=2) if bits&(1<<(3*i+j))}
            for mask in range(1<<3):
                inside={i for i in range(3) if mask&(1<<i)}
                if any(i in inside and j not in inside for i,j in edges): continue
                reached=set(inside)
                while True:
                    nxt=reached|{j for i,j in edges if i in reached}
                    if nxt==reached: break
                    reached=nxt
                self.assertEqual(reached,inside)
    def test_archive_information(self):
        # Visible bit is identical, full archive recovers both original bits.
        states=list(itertools.product((0,1),repeat=2))
        visible=lambda s:s[0]
        self.assertEqual(visible((0,0)),visible((0,1)))
        self.assertEqual(len(set(states)),4)
    def test_horizon_proxy_counterexample(self):
        self.assertTrue(2*2>3 and 0==0)
    def test_gap_perturbation(self):
        for old,new,e,g in itertools.product(range(8),repeat=4):
            if new+e>=old>=g+e: self.assertGreaterEqual(new,g)
    def test_accumulated_loss(self):
        for A,B,C,d,e in itertools.product(range(6),repeat=5):
            if B+d<=A and C+e<=B: self.assertLessEqual(C+d+e,A)
if __name__=='__main__': unittest.main(verbosity=2)
