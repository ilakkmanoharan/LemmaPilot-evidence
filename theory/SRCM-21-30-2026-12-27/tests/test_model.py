import unittest,sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'experiments'))
from run import run
class TestModel(unittest.TestCase):
    def test_all_modules(self):
        n=run()
        self.assertEqual(set(n),{str(i) for i in range(21,31)})
        self.assertTrue(all(v>0 for v in n.values()))
if __name__=='__main__':unittest.main()
