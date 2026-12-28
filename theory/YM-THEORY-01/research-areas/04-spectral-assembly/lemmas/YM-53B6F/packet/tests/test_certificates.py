from fractions import Fraction as F
import unittest

class TestActionBudget(unittest.TestCase):
    def test_two_sided_comparison(self):
        for d1 in [F(1,4),F(1,2),F(3,4),F(1)]:
            for d2 in [F(1,3),F(2,3),F(1)]:
                z=F(3);y=d2*z;x=d1*y
                self.assertGreaterEqual(x,d1*d2*z)
                self.assertGreater(d1*d2,0)
    def test_coarse_fine_energy(self):
        for B in (F(0),F(1,8),F(1,2),F(1)):
            D=F(1)
            for f in (F(0),F(1,4),F(5)):
                for c in (F(0),F(1,4),F(9)):
                    self.assertGreaterEqual(D*f+B*c,B*(f+c))
    def test_four_state_comparison(self):
        # Uniform reversible four-state example with two label fibers.
        # P = J + lambda_c v_c v_c^T + lambda_f (v_1 v_1^T+v_2 v_2^T).
        # Symbolic orthogonal projectors are represented by rational entries.
        pc=F(3,5); pf=F(1,5)
        vc=[1,1,-1,-1]; v1=[1,-1,0,0];v2=[0,0,1,-1]
        P=[[F(1,4)+pc*vc[i]*vc[j]/4+pf*(v1[i]*v1[j]+v2[i]*v2[j])/2 for j in range(4)] for i in range(4)]
        self.assertTrue(all(sum(row)==1 for row in P))
        d=min(P[i][j]/P[k][j] for i in range(4) for k in range(4) if i//2==k//2 for j in range(4))
        theta=d*d
        coarse=[[sum(P[x][y] for x in range(2*(i//2),2*(i//2)+2) for y in range(2*(j//2),2*(j//2)+2))/4 for j in range(4)] for i in range(4)]
        self.assertTrue(all(P[i][j]>=theta*coarse[i][j] for i in range(4) for j in range(4)))
        self.assertLessEqual(theta*(1-pc),1-max(pc,pf))
        self.assertLessEqual(1-max(pc,pf),1-pc)
    def test_strict_physical_slack(self):
        for a in (F(1,10),F(1,100),F(1,1000)):
            theta=F(1,4); c=F(1,2)
            self.assertLess(1-theta*c*a,1)

if __name__=='__main__': unittest.main()
