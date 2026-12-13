"""Check the installed daemon's TLS environment before it opens listeners."""

import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile


package = Path(sys.argv[1]).resolve(strict=True)
with tempfile.TemporaryDirectory(prefix="torando-tls-") as temporary:
    root = Path(temporary)
    (root / "sitecustomize.py").write_text(
        "import json, os, ssl, sys\n"
        "context = ssl.create_default_context()\n"
        "print('TORANDO_TLS_ENV=' + json.dumps({\n"
        " 'bundle': os.environ.get('SSL_CERT_FILE'),\n"
        " 'roots': len(context.get_ca_certs()),\n"
        " 'hostname': context.check_hostname,\n"
        " 'verify': context.verify_mode == ssl.CERT_REQUIRED,\n"
        " 'bytecode_disabled': sys.dont_write_bytecode,\n"
        "}), file=sys.stderr)\n"
    )
    result = subprocess.run(
        [str(package / "bin/torando-guid"), "--help"],
        env={"PATH": "/usr/bin:/bin", "HOME": temporary, "PYTHONPATH": temporary},
        capture_output=True,
        text=True,
        timeout=30,
        check=True,
    )
    records = [
        json.loads(line.removeprefix("TORANDO_TLS_ENV="))
        for line in result.stderr.splitlines()
        if line.startswith("TORANDO_TLS_ENV=")
    ]
    assert len(records) == 1, "Python daemon did not report its TLS environment"
    record = records[0]
    assert isinstance(record["bundle"], str), "Daemon has no explicit CA bundle"
    bundle = Path(record["bundle"]).resolve(strict=True)
    assert str(bundle).startswith("/gnu/store/"), "CA bundle must belong to the package closure"
    assert bundle.is_file() and os.access(bundle, os.R_OK)
    assert record["roots"] > 0, "CA bundle contains no trust anchors"
    assert record["hostname"] and record["verify"], "TLS authentication is required"
    assert record["bytecode_disabled"], "Root daemon must not write bytecode in the store"
    print(json.dumps({"daemon_tls_environment": "verified", **record}))
