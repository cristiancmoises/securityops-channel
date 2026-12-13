# Torando on Guix

Install both command-line and desktop controls from the channel:

```sh
guix install torando torando-gui
torando --version
torando-guid --help
```

`torando` 2.0.2 installs `torando` and `toroff` with explicit Bash, iptables,
IPv6 firewall, locking and process-inspection dependencies. Start Tor under
its own account with loopback listeners before enabling routing:

```text
SocksPort 127.0.0.1:9050
TransPort 127.0.0.1:9040
DNSPort 127.0.0.1:5353
VirtualAddrNetworkIPv4 10.192.0.0/10
AutomapHostsOnResolve 1
```

```sh
sudo torando --user "$USER"
sudo torando --status --user "$USER"
sudo toroff --user "$USER"
```

The scripts protect the selected UID. Applications delegating requests to a
different UID are outside this scope. Disconnect one controller before using
the other. The GUI manages its own firewall rules and daemon.

The CLI accepts redirected traffic at the selected Tor loopback listeners
when NAT retains the original output interface. The final reject rule keeps
other destinations blocked. Re-enable routing after upgrading an older CLI
ruleset so its rules match the new status checks.

Disconnect before upgrading an active GUI session. Its Linux rules now also
redirect DNS before the loopback exemption and restrict listener exceptions
to loopback destinations. Disconnect removes the older listener exceptions.

`torando-gui` 1.4.2 supplies the Mozilla certificate bundle from `nss-certs`
to both launchers through `SSL_CERT_FILE`. The daemon can authenticate HTTPS
exit checks when started by Shepherd independently of the login environment.
Certificate chain and hostname verification remain enabled. Both launchers
disable Python bytecode writes so a privileged daemon preserves the store
contents and their registered hashes. A running daemon
must be restarted with the new package to use the corrected environment.
Installing a user profile alone does not change a package pinned in a system
service. Update the service's package and reconfigure that system as well.
The daemon does not print its control token in startup or service logs.

On Guix, Tor service controls use Shepherd (`herd`) for status, start, stop
and restart. Systemd remains in use on Linux systems managed by systemd.

The GUI's Guix recipe is `(securityops packages torando-gui)` and the CLI's
recipe is `(securityops packages torando)`. Their source snapshots are genuine
`.zupt` archives. Builds check and extract the snapshots before installation.
The build farm discovers both exported packages through
`(securityops build-farm ci)`.

For an installed GUI package, run the daemon TLS regression check with:

```sh
python3 tests/torando-guix-runtime.py /gnu/store/…-torando-gui-1.4.2
```

The check starts the installed daemon launcher with an isolated environment
and inspects its Python TLS context before the daemon opens listeners. It
requires a readable store CA bundle, loaded trust anchors, certificate
verification and hostname verification. Live connection checks additionally
require a bootstrapped Tor service and reachable exit-verification endpoint.

Upstream 1.4.2 also adds Arch `.pkg.tar.zst` and native macOS `.pkg` and
`.dmg` downloads. For upstream package downloads, consult the release pages on
[GitHub](https://github.com/cristiancmoises/torando-gui/releases),
[Codeberg](https://codeberg.org/berkeley/torando-gui/releases) and
[SecurityOps](https://git.securityops.com.br/cristiancmoises/torando-gui/releases).
Follow the upstream README for each platform's installation prerequisites.
