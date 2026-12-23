"""Offline fixtures for manually versioned and coupled packages."""
import json
import os
from pathlib import Path
import subprocess
import unittest
ROOT=Path(__file__).resolve().parents[1]
FUNCTIONS=(ROOT/"update-channel").read_text().split("# ---- main --------------------------------------------------------------------",1)[0]

class CoupledUpdateTests(unittest.TestCase):
    def checker(self, function, fixture, rc=0):
        fake=r'''
CURL=(fixture_curl)
fixture_curl() { printf '%s\n' "$DATA"; return "$CODE"; }
git() { printf "deadbeef\trefs/tags/xlibre-xserver-25.3.0\n"; }
'''
        result=subprocess.run(["bash","-c",FUNCTIONS+fake+"\n"+function],
           env={**os.environ,"DATA":json.dumps(fixture),"CODE":str(rc)},
           cwd=ROOT,text=True,capture_output=True,timeout=10,check=False)
        self.assertEqual(result.returncode,0,result.stderr)
        return result.stdout.strip()
    def test_glances_hotfix_sorted_numerically(self):
        self.assertEqual(self.checker("latest_glances",[{"name":"v5.0.1rc1"},{"name":"v5.0.0.1"},{"name":"v5.0.0"},{"name":"v4.10.0"}]),"5.0.0.1")
    def test_glances_unknown_not_latest(self):
        self.assertEqual(self.checker("latest_glances",[{"name":"v5.1.0rc1"}]),"?")
    def test_openshot_stable_release(self):
        self.assertEqual(self.checker("latest_openshot",{"tag_name":"v4.3.0","draft":False,"prerelease":False}),"4.3.0")
    def test_openshot_prerelease_or_failed_api_unknown(self):
        self.assertEqual(self.checker("latest_openshot",{"tag_name":"v4.4.0","draft":False,"prerelease":True}),"?")
        self.assertEqual(self.checker("latest_openshot",{},rc=1),"?")
    def test_xlibre_numeric_tag_may_still_be_prerelease(self):
        self.assertEqual(self.checker("latest_xlibre",[
            {"tag_name":"xlibre-xserver-25.3.0","draft":False,"prerelease":True},
            {"tag_name":"xlibre-xserver-25.1.12","draft":False,"prerelease":False},
            {"tag_name":"xlibre-xserver-25.2.4","draft":False,"prerelease":False},
            {"tag_name":"xlibre-xserver-25.4.0","draft":True,"prerelease":False}]),"25.2.4")
    def test_xlibre_no_confirmed_release_is_unknown(self):
        self.assertEqual(self.checker("latest_xlibre",[
            {"tag_name":"xlibre-xserver-25.3.0","draft":False,"prerelease":True}]),"?")
        self.assertEqual(self.checker("latest_xlibre",[],rc=1),"?")
    def test_coupled_package_cannot_be_auto_refreshed(self):
        result=subprocess.run(["bash","-c",FUNCTIONS+"\ndo_update --only openshot"],cwd=ROOT,capture_output=True,text=True,timeout=10)
        self.assertNotEqual(result.returncode,0)
        self.assertIn("deliberate recipe update",result.stderr)
if __name__=="__main__":unittest.main()
