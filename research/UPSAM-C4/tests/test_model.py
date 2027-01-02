import importlib.util, pathlib, unittest
ROOT=pathlib.Path(__file__).resolve().parents[1]
spec=importlib.util.spec_from_file_location("checks",ROOT/"experiments/checks.py")
checks=importlib.util.module_from_spec(spec); spec.loader.exec_module(checks)
class Tests(unittest.TestCase):
    def test_exact(self):
        self.assertEqual(checks.run()['status'],'PASS')
    def test_independence_budget(self):
        result=checks.run()
        self.assertGreaterEqual(result['design']['heralds_per_phase'],50000)
    def test_total(self):
        r=checks.run()
        self.assertEqual(r['total_cases'],sum(r['checks'].values()))
if __name__=='__main__': unittest.main()
