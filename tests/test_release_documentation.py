import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

CURRENT_RELEASES = (
    ("PipeWire", "1.6.12"),
    ("Arelle", "2.48.1"),
    ("sdb", "2.6.4"),
    ("Tor", "0.4.9.18"),
    ("Tor Browser", "16.0.4"),
    ("yt-dlp", "2026.12.12"),
    ("OpenShot", "4.3.0"),
    ("libopenshot", "1.3.0"),
    ("libopenshot-audio", "1.2.0"),
    ("Kitty", "0.51.1"),
    ("XLibre Server", "25.2.4"),
    ("Google Chrome", "159.0.8154.112-1"),
    ("Ungoogled Chromium", "159.0.8154.112-1"),
    ("Zabbix", "8.0.0"),
    ("AusweisApp", "2.6.1"),
    ("MoneyPrinterTurbo", "1.3.10"),
    ("Wazuh agent/manager", "4.14.10"),
)


class ReleaseDocumentationTests(unittest.TestCase):
    def test_readmes_list_current_stable_recipes(self):
        for name in ("README.md", "README.pt-BR.md"):
            document = (ROOT / name).read_text(encoding="utf-8")
            with self.subTest(document=name):
                for package, version in CURRENT_RELEASES:
                    self.assertIn(f"| {package} | {version} |", document)

    def test_readmes_contain_every_channel_package_and_version(self):
        inventory = []
        for number, line in enumerate(
            (ROOT / "etc/build-farm/channel-packages.tsv")
            .read_text(encoding="utf-8")
            .splitlines(),
            1,
        ):
            fields = line.split("\t")
            self.assertEqual(len(fields), 5, f"inventory row {number}")
            module, export, package, version, _home_page = fields
            inventory.append((module, export, package, version))

        self.assertEqual(len(inventory), 207)
        self.assertEqual(len({row[1] for row in inventory}), len(inventory))

        for name in ("README.md", "README.pt-BR.md"):
            document = (ROOT / name).read_text(encoding="utf-8")
            catalog = document.split("<!-- package-catalog:start -->", 1)[1]
            catalog = catalog.split("<!-- package-catalog:end -->", 1)[0]
            rows = [line for line in catalog.splitlines() if line.startswith("| `")]
            self.assertEqual(len(rows), len(inventory), name)
            for row in rows:
                self.assertEqual(len(row.strip("|").split("|")), 5, (name, row))
            with self.subTest(document=name):
                for module, export, package, version in inventory:
                    self.assertIn(
                        f"| `{module}` | `{export}` | `{package}` | {version} |",
                        catalog,
                    )

    def test_usage_guide_matches_current_ausweisapp_recipe(self):
        document = (ROOT / "docs/usage.md").read_text(encoding="utf-8")
        self.assertIn("| `ausweisapp` 2.6.1 |", document)
        self.assertNotIn("| `ausweisapp` 2.6.0 |", document)
        self.assertIn("Wazuh agent and manager 4.14.10", document)


if __name__ == "__main__":
    unittest.main()
