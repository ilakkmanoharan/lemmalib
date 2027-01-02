import json, pathlib, subprocess, tempfile, unittest
import audit

class PreflightTest(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.root = pathlib.Path(self.tmp.name)
        self.old = audit.MANIFEST
        config = {"theorem_names":["Test.target"], "challenge_module":"ComparatorChallenges.BSD",
                  "solution_module":"OAI.NumberTheory.BSD.WeakBSD", "permitted_axioms":sorted(audit.ALLOWED),
                  "enable_nanoda":False}
        self.files = {"lean/ComparatorChallenges/BSD.json":json.dumps(config),
                      "lean/lean-toolchain":"leanprover/lean4:v4.34.1", "lean/proof.lean":"theorem fixture : True := trivial\n"}
        for name, contents in self.files.items():
            dest = self.root/name; dest.parent.mkdir(parents=True, exist_ok=True); dest.write_text(contents)
        def g(*args):
            return subprocess.check_output(["git","-C",str(self.root),*args],stderr=subprocess.STDOUT)
        g("init","-q"); g("add","."); g("-c","user.name=fixture","-c","user.email=fixture@example.org","commit","-qm","fixture")
        audit.MANIFEST = {"commit":g("rev-parse","HEAD").decode().strip(),"theorem":"Test.target",
                          "toolchain":"leanprover/lean4:v4.34.1",
                          "blobs":{name:audit.blob_id(data.encode()) for name,data in self.files.items()}}
    def tearDown(self):
        audit.MANIFEST=self.old; self.tmp.cleanup()
    def test_preflight_never_claims_proof(self):
        r=audit.preflight(self.root)
        self.assertEqual(r["status"],"preflight_only")
        self.assertFalse(r["independent_kernel_verified"])
        self.assertIsNone(r["observed_axioms"])
    def test_dirty_checkout_rejected(self):
        (self.root/"lean/proof.lean").write_text("modified")
        with self.assertRaisesRegex(ValueError,"dirty"): audit.preflight(self.root)
    def test_wrong_pin_rejected(self):
        audit.MANIFEST["commit"]="0"*40
        with self.assertRaisesRegex(ValueError,"wrong upstream commit"): audit.preflight(self.root)
    def test_wrong_blob_rejected(self):
        audit.MANIFEST["blobs"]["lean/proof.lean"]="0"*40
        with self.assertRaisesRegex(ValueError,"blob mismatch"): audit.preflight(self.root)
    def test_changed_config_rejected(self):
        audit.MANIFEST["theorem"]="Wrong.target"
        with self.assertRaisesRegex(ValueError,"unexpected challenge"): audit.preflight(self.root)

if __name__ == "__main__": unittest.main()
