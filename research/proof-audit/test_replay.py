import pathlib, tempfile, unittest, sys
from replay import run_command
class ReplayTest(unittest.TestCase):
 def test_log_and_hash(self):
  with tempfile.TemporaryDirectory() as d:
   root=pathlib.Path(d)
   r=run_command([sys.executable,"-c","print('fixture')"],root,root/"log.txt",5)
   self.assertEqual(r["exit_code"],0)
   self.assertEqual((root/"log.txt").read_text(),"fixture\n")
   self.assertEqual(len(r["sha256"]),64)
 def test_nonzero(self):
  with tempfile.TemporaryDirectory() as d:
   root=pathlib.Path(d)
   r=run_command([sys.executable,"-c","raise SystemExit(3)"],root,root/"log.txt",5)
   self.assertEqual(r["exit_code"],3)
 def test_timeout(self):
  with tempfile.TemporaryDirectory() as d:
   root=pathlib.Path(d)
   r=run_command([sys.executable,"-c","import time;time.sleep(2)"],root,root/"log.txt",1)
   self.assertTrue(r["timed_out"])
if __name__=="__main__":unittest.main()
