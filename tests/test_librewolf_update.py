"""Check the LibreWolf release detector against current Forgejo API shapes."""

import json
import os
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
OFFICIAL = "https://librewolf.dev/api/v1/repos/librewolf/source/releases?limit=20"
TAGS = "https://codeberg.org/api/v1/repos/librewolf/source/tags?limit=20"


class LibreWolfUpdateTests(unittest.TestCase):
    def check_versions(self, replies):
        text = (ROOT / "update-channel").read_text()
        start = text.index("latest_librewolf() {")
        end = text.index("\nlatest_mullvad()", start)
        function = text[start:end]
        with tempfile.TemporaryDirectory(prefix="librewolf-updater-") as temp:
            state = Path(temp)
            (state / "responses.json").write_text(json.dumps(replies))
            curl = state / "curl"
            curl.write_text(
                "#!/usr/bin/env python3\n"
                "import json, os, pathlib, sys\n"
                "state = pathlib.Path(os.environ['RELEASE_FIXTURE'])\n"
                "url = sys.argv[-1]\n"
                "with (state / 'requests').open('a') as file: file.write(url + '\\n')\n"
                "replies = json.loads((state / 'responses.json').read_text())\n"
                "if url not in replies: sys.exit(22)\n"
                "sys.stdout.write(replies[url])\n"
            )
            curl.chmod(0o700)
            env = os.environ.copy()
            env["RELEASE_FIXTURE"] = str(state)
            env["PATH"] = str(state) + os.pathsep + env["PATH"]
            result = subprocess.run(
                ["bash", "-o", "pipefail", "-c",
                 "CURL=(curl -fsSL --max-time 20)\n" + function + "\nlatest_librewolf"],
                env=env, capture_output=True, text=True, timeout=10, check=True,
            )
            requests = (state / "requests").read_text().splitlines()
        return result.stdout.strip(), requests

    def test_current_official_release_precedes_stale_old_releases(self):
        version, requests = self.check_versions({
            OFFICIAL: json.dumps([{"tag_name": "162.0.1-1", "draft": False, "prerelease": False}]),
        })
        self.assertEqual(version, "162.0.1-1")
        self.assertEqual(requests, [OFFICIAL])

    def test_selects_highest_stable_numeric_version(self):
        version, requests = self.check_versions({
            OFFICIAL: json.dumps([
                {"tag_name": "162.0-1"}, {"tag_name": "163.0-1", "draft": True},
                {"tag_name": "164.0-1", "prerelease": True},
                {"tag_name": "165.0rc1-1"}, {"tag_name": "162.0.1-1"},
            ]),
        })
        self.assertEqual(version, "162.0.1-1")
        self.assertEqual(requests, [OFFICIAL])

    def test_browser_version_precedes_packaging_revision(self):
        cases = (
            (["162.0-2", "162.0.1-1"], "162.0.1-1"),
            (["162.0.1-2", "162.0.1-10"], "162.0.1-10"),
            (["162.0.0-1", "162.0-3"], "162.0-3"),
        )
        for releases, expected in cases:
            with self.subTest(releases=releases):
                version, requests = self.check_versions({
                    OFFICIAL: json.dumps([{"tag_name": tag} for tag in releases]),
                })
                self.assertEqual(version, expected)
                self.assertEqual(requests, [OFFICIAL])

    def test_falls_back_to_current_codeberg_tags(self):
        for failed_response in ("<html>Unavailable</html>", "[]", '{"message":"Unavailable"}'):
            with self.subTest(response=failed_response):
                version, requests = self.check_versions({
                    OFFICIAL: failed_response,
                    TAGS: json.dumps([{"name": "162.0.1-1"}, {"name": "161.0.1-1"}]),
                })
                self.assertEqual(version, "162.0.1-1")
                self.assertEqual(requests, [OFFICIAL, TAGS])

    def test_reports_unknown_when_both_sources_are_unavailable(self):
        self.assertEqual(self.check_versions({}), ("?", [OFFICIAL, TAGS]))

    def test_rejects_non_version_tag_names(self):
        version, requests = self.check_versions({
            OFFICIAL: json.dumps([{"tag_name": "../162.0-1"}, {"tag_name": "162.0-1; exit 0"}]),
            TAGS: json.dumps([{"name": "162.0.1-1"}]),
        })
        self.assertEqual(version, "162.0.1-1")
        self.assertEqual(requests, [OFFICIAL, TAGS])


if __name__ == "__main__":
    unittest.main()
