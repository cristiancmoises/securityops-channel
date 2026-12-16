"""Check incomplete upstream results without contacting package hosts."""

import os
from pathlib import Path
import subprocess
import unittest


ROOT = Path(__file__).resolve().parents[1]
FUNCTIONS = (ROOT / "update-channel").read_text().split(
    "# ---- main --------------------------------------------------------------------", 1
)[0]


class UpdateStatusTests(unittest.TestCase):
    def check_result(self, report, refresh_status=0, current="1.0"):
        environment = os.environ.copy()
        environment.update(
            FIXTURE_REPORT=report,
            FIXTURE_REFRESH_STATUS=str(refresh_status),
            FIXTURE_CURRENT=current,
            NO_COLOR="1",
        )
        fixture = r'''
REFRESH_PKGS=(fixture)
CHECKER=()
FORGE_APP=()
GUIX=fixture_guix
fixture_guix() {
  printf '%s\n' "$FIXTURE_REPORT"
  return "$FIXTURE_REFRESH_STATUS"
}
cur_ver() { printf '%s\n' "$FIXTURE_CURRENT"; }
do_check
'''
        return subprocess.run(
            ["bash", "-c", FUNCTIONS + fixture],
            cwd=ROOT,
            env=environment,
            capture_output=True,
            text=True,
            timeout=15,
            check=False,
        )

    def test_explicit_current_release_is_confirmed(self):
        result = self.check_result(
            "fixture.scm:1:2: 1.0 is already the latest version of fixture"
        )
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn("1.0 (latest)", result.stdout)
        self.assertIn("0 unknown/failed", result.stdout)

    def test_new_release_is_reported(self):
        result = self.check_result(
            "fixture.scm:1:2: fixture would be upgraded from 1.0 to 2.0"
        )
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn("1.0 -> 2.0", result.stdout)
        self.assertIn("1 auto-updatable", result.stdout)

    def test_zero_status_without_release_evidence_is_incomplete(self):
        for report in (
            "",
            "fixture.scm:1:2: warning: no updater for fixture",
            "fixture.scm:1:2: warning: updater failed to determine available releases",
            "fixture.scm:1:2: warning: 1.0 is greater than the latest known version",
            "other.scm:1:2: 1.0 is already the latest version of other",
        ):
            with self.subTest(report=report):
                result = self.check_result(report)
                self.assertEqual(result.returncode, 1, result.stderr)
                self.assertNotIn("(latest)", result.stdout)
                self.assertIn("1 unknown/failed", result.stdout)
                self.assertIn("audit incomplete", result.stdout)

    def test_refresh_failure_remains_incomplete(self):
        result = self.check_result(
            "fixture.scm:1:2: 1.0 is already the latest version of fixture", 1
        )
        self.assertEqual(result.returncode, 1, result.stderr)
        self.assertNotIn("(latest)", result.stdout)
        self.assertIn("guix refresh failed (exit 1)", result.stdout)

    def test_missing_current_version_remains_incomplete(self):
        result = self.check_result("", current="")
        self.assertEqual(result.returncode, 1, result.stderr)
        self.assertIn("current version lookup failed", result.stdout)


if __name__ == "__main__":
    unittest.main()
