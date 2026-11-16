"""Check the pinned Zupt source and its current terminal/Guix fixture guards."""

import hashlib
import os
import re
import stat
import tarfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RECIPE = ROOT / "securityops/packages/zupt.scm"


def archive_base32(path):
    digest = hashlib.sha256(path.read_bytes()).digest()
    alphabet = "0123456789abcdfghijklmnpqrsvwxyz"
    value = int.from_bytes(digest, "little")
    return "".join(alphabet[(value >> (5 * i)) & 31] for i in range(51, -1, -1))


def source_archive():
    supplied = os.environ.get("ZUPT_SOURCE_ARCHIVE")
    if not supplied:
        raise ValueError("ZUPT_SOURCE_ARCHIVE is required; no source is downloaded")
    path = Path(supplied)
    try:
        mode = path.lstat().st_mode
    except FileNotFoundError:
        raise ValueError("ZUPT_SOURCE_ARCHIVE does not exist") from None
    if not stat.S_ISREG(mode):
        raise ValueError("ZUPT_SOURCE_ARCHIVE must be a regular file, not a symlink")
    pins = re.findall(r'\(base32\s+"([0-9a-z]{52})"\)', RECIPE.read_text())
    if pins != [archive_base32(path)]:
        raise ValueError("ZUPT_SOURCE_ARCHIVE SHA-256 does not match recipe pin")
    return path


def required_member(archive, path):
    try:
        member = archive.getmember(path)
    except KeyError:
        raise AssertionError("required archive member missing: " + path) from None
    if not member.isfile():
        raise AssertionError("required archive member is not a regular file: " + path)
    return member


class ZuptPromptPatchTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.archive = source_archive()

    def test_recipe_pin_matches_the_source_used_by_these_checks(self):
        pins = re.findall(r'\(base32\s+"([0-9a-z]{52})"\)', RECIPE.read_text())
        self.assertEqual(pins, [archive_base32(self.archive)])

    def test_upstream_terminal_guards_need_no_obsolete_patch(self):
        recipe = RECIPE.read_text(encoding="utf-8")
        self.assertNotIn("zupt-password-prompt-test-race.patch", recipe)
        self.assertNotIn("zupt-password-entry-test-race.patch", recipe)
        self.assertNotIn("fix-password-test-race", recipe)
        with tarfile.open(self.archive, "r:gz") as archive:
            path = "zupt-5.2.10/tests/test_password_tty_signal.sh"
            member = required_member(archive, path)
            self.assertTrue(member.isfile() and member.mode & 0o111)
            self.assertNotIn(
                "zupt-5.2.10/tests/test_password_prompt_signal.sh", archive.getnames()
            )
            stream = archive.extractfile(member)
            assert stream is not None
            with stream:
                test = stream.read().decode("utf-8")
        self.assertIn("deadline = time.monotonic() + 10", test)
        self.assertIn("password prompt was displayed before echo was disabled", test)
        self.assertIn("terminal echo was not disabled during prompt", test)
        self.assertIn("terminal echo is disabled after interrupted prompt", test)
        self.assertIn(
            "assert_interrupted(process, slave, initial, signal.SIGINT)", test
        )

    def test_guix_fixture_patch_paths_exist_in_the_actual_source(self):
        paths = set(re.findall(r'"(tests/[^"\n]+\.sh)"', RECIPE.read_text()))
        self.assertIn("tests/test_static_analysis_harness.sh", paths)
        self.assertIn("tests/test_atomic_archive_output_probe.sh", paths)
        with tarfile.open(self.archive, "r:gz") as archive:
            for path in paths:
                with self.subTest(path=path):
                    required_member(archive, "zupt-5.2.10/" + path)


if __name__ == "__main__":
    unittest.main()
