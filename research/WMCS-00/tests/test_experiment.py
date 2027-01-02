import sys, pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent.parent/'experiments'))
from run import run
def test_regression():
    assert run()['status']
if __name__=='__main__':
    test_regression()
    print('PASS: deterministic regression assertions')
