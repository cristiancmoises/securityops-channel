# Changelog

All notable changes to the **securityops** Guix channel are documented here.
Format per [Keep a Changelog](https://keepachangelog.com/en/1.1.0/); released by
tag rather than SemVer of the code.

## [Unreleased]

### Glances 5.0.1

- Update to the stable upstream release, with the verified source hash. The native package build, version and local CPU/memory sampling passed. Selected upstream CPU sampler, configuration and curses formatter suites passed (157 tests, two skipped).

### Minimal workstation channel dependencies

- Port the Wayland clipboard dependency rewrite and Mullvad Shepherd service, preserving upstream licenses and behavior.
- Add the two package catalog entries and document configuration imports.

### Security Ops Typeface 0.2.2

- Add `font-securityops`: eight verified TrueType faces, including compact Mono. Preserve copyright and package only the owner-authorized binary distribution.

### Package maintenance

- Update the Hydra recipe to 9.9 with the pinned stable upstream commit.
  The private build succeeded, and an isolated version-only invocation
  confirmed the executable; no network targets or credential tests were used.

### OpenShot 4.3.0

- Update OpenShot, libopenshot 1.3.0 and libopenshot-audio 1.2.0 together.
  The library uses CPU FFmpeg 9.0.2; NVIDIA package selection is unchanged.
- Preserve required MIT Signalsmith sources and install all upstream notices;
  make the video-gap test fixture explicit while retaining its assertions.
- The native library passed all 691 tests; isolated CLI validation rendered
  50 H.264/AAC frames with matching video/audio duration and verified an octave
  pitch shift from 440 Hz to 880 Hz. The final library's ten license/author
  files match upstream byte for byte. GUI and the inherited disabled app test
  suite remain unverified; these are private build-farm results, not public
  substitute availability.

### Browser security updates

- Update Google Chrome and portable Ungoogled Chromium to 159.0.8154.112-1.
  Verify the upstream archive hashes, both Guix wrapper builds, local JavaScript,
  canvas and PNG rendering, and namespace/seccomp sandbox status in a loopback-only
  test namespace. Chromium's matching chromedriver version was checked.
- The test builds remain private. Chrome's redistribution restrictions and
  portable Chromium's non-substitutable setting are unchanged. Desktop
  integration and users' existing profiles were not tested.

### Zabbix 8.0.0

- Update all nine components, frontend and schemas to the stable 8.0 release.
- Select supported PostgreSQL 17 in both the server and complete manifest;
  use the OpenSSL input matching Net-SNMP during the server build.
- Verify agent protocols, UTF-8 PostgreSQL schema/server startup, SQLite proxy,
  Java/JMX, sandboxed Chrome PDF rendering, JavaScript and PHP setup rendering
  with isolated local fixtures. Existing databases need an 8.0 migration.

### RustDesk 1.5.5

- Pin the client binary and its matching recursive source checkout; fail the
  build when the Cargo package version differs from the binary release.
- Verify client startup, server interfaces and local peer registration in an
  isolated network. Server OSS remains at its independent 1.1.16 release.

### Scientific desktop, identity and audio updates

| Package | Version | Validation |
|---|---|---|
| MatLivre | 0.2.1 | Documents, persistent workspace and installed Emacs integration |
| DigiDoc4 | 4.11.2 | ASiC import, malformed input rejection and signed configuration |
| libdigidocpp | 4.5.2 | Installed library acceptance and tamper rejection |
| PipeWire | 1.6.12 | Upstream tests and isolated audio playback/capture |
| WirePlumber | 0.5.19 | Upstream tests and session management with PipeWire |

Audio checks use a virtual sink. Card readers and live signature services
require separate hardware and network validation.

### fping 5.6

- Update the source to the stable 5.6 release and its published checksum.
- Pass all four upstream test programs for output, sockets, fping and statistics.

### ArtCraft desktop applications

- Update DeckCraft 0.20.0, DesignCraft 0.22.0, EffectCraft 0.26.0, FigCraft
  0.20.0, FilmCraft 0.21.1, LightCraft 0.23.0, PhotoCraft 0.24.6, SoundCraft
  0.21.0, and VectorCraft 0.25.3.
- Refresh the notices for the bundled fonts, accessibility libraries,
  translations, and media codecs to match the releases' sources.

### CADCraft 0.21.0 (2026-12-15)

- Update the Linux bundle and the notices for its locked dependencies.
- Check DXF import, DWG conversion and DWG reimport with the same reference
  drawing during the package build.

### PdfCraft 0.23.2

- Update the Linux bundle and the notices for AccessKit, egui, and fonts.
- Check text extraction and page rendering from a PDF whose filename contains
  spaces during the package build.

### GridCraft 0.20.0

- Update the Linux bundle and the notices for its locked dependencies.
- Verify that importing CSV and reopening the resulting XLSX preserves cells
  with accented characters.

### WordCraft 0.21.0

- Update the Linux bundle and the notices for its locked dependencies.
- Verify that WordCraft preserves text after saving and reopening a DOCX.

### XLibre and yt-dlp

- Update XLibre Server to the stable 25.2.4 tag.
- Update yt-dlp to 2026.12.12.

### Browser, VPN and XBRL updates

- Update Tor Browser to 16.0.4 with Firefox ESR 153.9 and matched translations.
- Update Google Chrome to 159.0.8154.107-1 and Ungoogled Chromium to 159.0.8154.58-2.
- Update Mullvad VPN to 2026.6 and Arelle to 2.48.1.

### Arduino IDE 2.3.11 (2026-12-15)

- Update the Linux bundle to Arduino IDE 2.3.11, which includes Arduino CLI
  1.6.0. Use the same release tag for the bundle and its documentation.

### Changed — stable package refresh (2026-11-01)

- Updated PipeWire 1.6.11, Arelle 2.47.4, sdb 2.6.2, Tor 0.4.9.15,
  yt-dlp 2026.10.26, OpenShot 4.1.0 and XLibre 25.2.3.
- Updated Chrome and portable Chromium to 156.0.8078.79-1. Chrome remains
  subject to its vendor license and is not eligible for public substitutes.
- Updated Tor Browser to 16.0 with its matching source, translations, locales,
  NoScript and asset bundle. The published source and asset signatures were
  checked against the Tor Browser Developers release key.
- Corrected the documented Zabbix version to the existing 7.4.16 package.

### Added — Zen Browser (2026-10-23)

- Added `zen-browser-bin` 1.23.4b from the official x86_64 Linux archive,
  with a pinned hash, desktop launcher, license and source directions.
- Managed updates through Guix and included the PulseAudio client library.
- Verified package metadata, build, version and offline headless rendering.

### Added — electronics, remote desktop and monitoring (2026-10-07)

- ngspice and libngspice 47 with matched inputs and installed numerical/API
  checks, including a negative for zero-exit interpreter errors.
- Arduino IDE 2.3.10 with an FHS toolchain runtime; editor and Uno Blink
  compilation checked. Unsupported upstream Electron and renderer-isolation
  limitations remain documented; hardware workflows are not certified.
- RustDesk client 1.4.9 and Server OSS 1.1.16, including hbbs, hbbr and
  rustdesk-utils. Private GUI, server readiness and rendezvous registration
  checks do not imply a complete authenticated desktop-session test.
- Zabbix 7.4.15 collectors, PostgreSQL server, SQLite proxy, command tools,
  PHP frontend, schemas, Java Gateway and scheduled PDF report service.
  Verify synthetic JMX queries, real PDF rendering and local JavaScript;
  include a complete-component manifest for a separately selected profile;
  keep the maintenance template available before
  database setup; only administrator-managed configuration points to /etc.

### Changed — verified package refresh (2026-10-07)

- Chrome 155.0.8059.39-1 and portable Chromium 154.0.8037.97-1; final default
  grafts, rendering, JavaScript and namespace/seccomp checks passed.
- Tor 0.4.9.14, sdb 2.5.8 and radare2 6.2.4. Rebase the system-sdb patch,
  register the missing tmp filesystem and correct the build-library test
  fixture without changing sandbox assertions.
- libdigidocpp 4.5.1, libevdev 1.14.0 and Xwayland 24.1.14 with native tests;
  preserve the private XML/XSLT/TLS security dependency graph.
- Arelle's private vcs-versioning 2.6.0, filelock 4.0.12, lxml 6.1.3 and
  hatchling 1.32.4; preserve upstream requirements and installed acceptance.
- Organize the existing guides by purpose and document validation limits.
  No profiles, production services, certificates or system drivers changed.

Wazuh is not yet a runnable channel package. Full-stack native integration
and authenticated alert forwarding remain outstanding; incomplete definitions
are not included in this release.

### Added — FFmpeg 9.0.2 and NVENC headers 13.1.15.0 (2026-10-03)

- Added a general-purpose FFmpeg build and a separate NVIDIA new-feature
  variant with NVENC/NVDEC enabled. The updated headers bind runtime libraries
  to the selected driver, not an older userspace stack.
- Removed the obsolete FFmpeg 9 libshaderc configure flag while retaining the
  shader compiler needed for Vulkan. Kept FATE enabled and supplied the optional
  Frei0r plugins at build time to run all three Frei0r tests, including the new
  source-filter test, instead of retaining the inherited Frei0r exclusions.
- Added recipe regression tests and English/pt-BR installation notes. Installing
  these packages does not change or activate the kernel driver.
- Validated both native builds and 2,895 FATE tests per variant on x86_64-linux.
  Short synthetic NVENC/NVDEC H.264, HEVC and AV1 checks passed at 4K/23 fps
  on RTX 4060/driver 615.71.09, along with CPU H.264/AAC and color metadata
  checks. Other GPUs, architectures and application capture backends are not
  covered by this validation.

### Changed — TurboRec 3.10.2 (2026-10-02)

- Updated the pinned public source to 3.10.2, with profile-aware GPU checks,
  visible startup errors and recording-finalization safeguards.
- Included the existing English/pt-BR guides and screenshot. Enabled upstream
  tests and installed-command checks, and pinned the generated launcher
  interpreters to the Guix store instead of relying on `/bin/sh`.

### Added — Lacuna Web PKI native host (2026-09-27)

- Added `lacuna-webpki` 2.16.0 for x86_64 Linux from the vendor's pinned RPM.
  The Guix build adapts its executable and installs Firefox, Chromium and Edge
  native messaging manifests. The browser extension remains a separate install.
- Documented declarative Guix Home connections and the vendor's discontinued
  Linux support status in English and Portuguese.

### Changed — guixvis 0.8.0 (2026-09-25)

- Updated guixvis to 0.8.0 with per-tab terminal filters, exact dependency
  searches, quieter terminal graphs, rectangle web graphs, right-click Back
  navigation, and the Emacs library.
- The package now installs the Emacs library, security guide, documentation,
  and media assets alongside the terminal and web executable.  It retains the
  existing offline Cargo vendor and enabled build tests.
- The channel uses a plain `.tar` source input for Guix; public release
  downloads remain `.zupt` archives.

### Changed — guixvis 0.5.0 (2026-09-22)

- Updated guixvis to 0.5.0: query terms are AND-ed and ranked as their
  geometric mean, name matches beat synopsis matches, exact substrings beat
  scattered fuzzy ones, and a candidate prefilter rejects hopeless haystacks
  before scoring (the test suite proves the result set is unchanged). The
  empty search box browses the highest-fan-in hubs, and every result row shows
  the license chip plus the dependency/dependent counts.
- Release artifacts keep shipping as `.zupt` (level 9) on the forges; the
  channel keeps a `.tar.gz` source for the build daemon. Isolated build
  verified.


### Fixed — guixvis 0.4.1 (2026-09-19)

- The Content-Security-Policy header now travels with every response; before
  this, scripts, styles and the API were served without it (only the HTML
  document carried the policy). Regression test included. Release artifacts
  continue to be published as `.zupt` (level 9).


### Changed — guixvis 0.4.0 (2026-09-19)

- Updated guixvis to 0.4.0: the terminal graph is calmer (dots instead of
  blobs, faded edges, `e` cycles the edge modes, `l` toggles hub labels), the
  web graph places labels with measured boxes and a halo instead of letting
  them collide, and both frontends gained a pure-black "tron" theme.
- The web API moved its CSP into the response middleware, caps request bodies
  at 8 KB and gzips JSON payloads (a graph answer drops from 33 KB to 4.8 KB).
- Release artifacts are published as `.zupt` (level 9) on every forge; the
  channel keeps a plain `.tar.gz` source because the build daemon has to
  unpack it without extra tools. Verified with an isolated derivation build.


### Changed — guixvis 0.3.0 (2026-09-19)

- Updated guixvis to 0.3.0: the terminal graph now colours nodes by BFS depth
  and dependency kind, sizes them by fan-in/fan-out, haloes the selection and
  carries a legend, so the picture is readable rather than decorative.
- Startup dropped from about 126 ms to 30 ms for 32,500 packages: the cache is
  a binary snapshot of the resolved index instead of gzipped JSON.
- The local web UI refuses cross-site requests, validates package names and
  sends the usual hardening headers; the embedded Guile script is now written
  into a private 0700 directory as 0600.
- The vendored Cargo registry is unchanged (no dependency changes); the source
  tarball is regenerated from the v0.3.0 tag.


### Added — guix-xsearch extension, yt-dlp and ytfzf video tooling (2026-09-17)

- Vendored the guix-xsearch extension (tag 2.3) from
  https://codeberg.org/Baleine/guix-xsearch into a new
  `(securityops packages xsearch)` module, so no separate channel is needed.
  The package builds and the extension loads under the running system Guix;
  a Xapian cache must be built with `guix xsearch --index` before searching.
- Added yt-dlp 2026.08.19, bumped ahead of Guix's 2026.07.04, and ytfzf 2.6.2,
  which now uses the channel's yt-dlp. Both build; the yt-dlp suite passed
  with Guix's usual network-test exclusions.

### Changed — lynis re-verification, PipeWire 1.6.9, libinput 1.32.0, Mullvad 2026.5 (2026-09-17)

- lynis stays at 3.1.7, still the latest upstream release: the pinned source
  hash was recomputed byte-exact, the build with the inherited lynis-sdk
  suite passed again, and lynis 3.1.7 was installed in the user profile. The
  system profile still ships Guix's 3.1.1 and precedes the user profile in
  PATH, so the system-wide upgrade remains an owner reconfigure.
- Updated pipewire-latest to 1.6.9 and rebuilt wireplumber-latest against it.
- Updated libinput-minimal-latest to 1.32.0; wlroots-latest rebuilt against
  it and the River runtime derivation still evaluates.
- Updated mullvad-vpn-desktop to 2026.5: the source is again the GitHub
  release asset (cdn.mullvad.net was unusable from this host), the deb
  members were checked against the recipe phases, the icon path now uses the
  512x512 size the 2026.5 deb actually ships, and a `guix build --check`
  rebuild matched the first build.
- The channel-wide release audit found no other outdated recipe. VLC stays
  at 3.0.23 because the 3.0.24 tag has no published release artifacts, and
  the ungoogled-chromium source package remains Guix's re-export (upstream is
  at 153.0.8010.52-1 while the pinned Guix carries 150.0.7871.46-1); the
  portable binary package is already current.

### Changed — guixvis 0.2.0 (2026-09-17)

- Updated guixvis to 0.2.0: both the TUI and the web UI gain eight
  selectable color themes (dark, one, light, dracula, nord, gruvbox-dark,
  tokyo-night, catppuccin-mocha); the web theme choice persists between
  sessions and the graph canvas repaints with the chosen palette.  The
  vendored Cargo registry is unchanged (no dependency changes); the source
  tarball is regenerated from the v0.2.0 tag and the package builds in an
  isolated derivation with the full test suite.


### Added — guixvis package explorer (2026-09-17)

- Added `guixvis` 0.1.0: a first-party TUI plus local web UI for exploring
  GNU Guix packages (fuzzy search, dependency and reverse-dependency trees,
  force-directed graph, and `guixvis web` with clickable graph bubbles).
  Built from source with a vendored Cargo registry (`cargo --frozen`,
  offline), following the Mirim pattern. Build and full test suite verified
  in an isolated derivation; installed docs include the English and
  Portuguese READMEs and the GPL-3.0-or-later license text.

### Changed — workstation and River package refresh (2026-09-17)

- Updated Fish, Tor, Tor Browser, Chrome, portable Chromium, LibreWolf,
  MoneyPrinterTurbo and three XLibre drivers. Browser source builds are still
  being validated at the time of this refresh.
- Added explicit River 0.4.8 and desktop-helper packages, with current Wayland
  dependencies. Included fixes and integration regressions for active-keyboard
  metadata and layer-shell size negotiation before the first buffer.
- Added PipeWire 1.6.8 and WirePlumber 0.5.17 package bindings. Their upstream
  tests and private integration check passed; installing them does not activate
  or replace the running audio service.
- Updated the package inventory, usage examples and English/Portuguese
  validation notes. Physical-session acceptance remains outside this refresh.

### Changed — Esquema and Mirim source packages (2026-09-06)

- Updated Esquema to 0.3.0 with standard staged installation, installed-library
  resolution, portable hardening flags and English/Brazilian Portuguese guides.
- Corrected Esquema's free-software license metadata to AGPL-3.0-or-later.
- Updated Mirim to 1.1.1 and replaced the prebuilt CLI/signing package with a
  build from tagged source and vendored Cargo dependencies; tests run offline.
- Esquema checks installation and FFI loading inside the Guix build sandbox;
  namespace/security integration tests run separately on the host.

### Fixed — authenticated channel configuration and integrated XLibre

- Included XLibre's server, driver definitions and `(xlibre)` compatibility API
  directly in SecurityOps; removed the external guix-xlibre dependency.
- Added the owner's signed small-guix fork introduction and synchronized its
  keyring on both Forgejo mirrors. Earlier history was not rewritten.
- Updated the user/root channel template to eight authenticated, primary-forge
  entries. Root installation requires rerunning the supplied installer.
- See [channel authentication](README.md#authentication).

### Changed — package and documentation refresh (2026-09-06)

- Updated Fish, Emacs, Chrome, Chromium binary, Tor Browser, Nmap, SDB,
  Radare2, age, Evelin, Torando GUI, Zupt, TurboRecorder, MoneyPrinterTurbo
  and Kitty's purego dependency.
- Regenerated Fish Cargo sources, adapted Emacs 31 patches, initialized
  Radare2's isolated test fixture and corrected age's embedded version.
- Replaced duplicated README release text with concise English and Portuguese
  guides; separated the package index, usage examples and dated validation.
- Recorded incomplete builds and upstream-version exceptions during validation.
  Deployment requires reconfiguring the profile that owns each package.

### Changed — Zupt rename and channel refresh (2026-09-01)

- Replaced the `vaptvupt` and `vaptvupt-gui` packages with **`zupt`** and
  **`zupt-gui`** at **5.2.8**, using the verified upstream release tarball.
  The channel and GUI launcher now install only the restored Zupt names; no
  legacy package, command, GUI alias, desktop entry, or vendored tarball is
  retained.  VaptVupt remains named only where it denotes Zupt's bundled codec.
- Updated **Google Chrome → 152.0.7977.64**, **LibreWolf → 153.0.4-1**, and
  **Tor Browser/assets → 15.0.20**.  Corrected the malformed Guix hashes in
  the in-progress LibreWolf and Tor Browser updates, so every channel module
  evaluates again.
- Restored the XLibre overlay to the latest upstream **25.2.2** tag and its
  verified source hash.  The inherited obsolete Intel patch remains omitted.
- Corrected `radare2`'s propagated `sdb` input to use the channel's 2.5.0
  package, avoiding the profile conflict with Guix's inherited 2.4.6 copy.

### Changed — XLibre 25.2.2 and OpenShot 4.0.0 (2026-08-31)

- Added `(securityops packages xlibre)` with `xlibre-server` 25.2.2 from the
  official `xlibre-xserver-25.2.2` tag, with a verified Guix git-fetch hash.
  It inherits the guix-xlibre recipe while omitting its obsolete Intel patch.
- Updated **OpenShot 3.5.1 → 4.0.0** with `guix refresh -u`; the inherited
  disabled test phase remains necessary because upstream's post-3.5 test
  layout no longer matches Guix's old test entry point.

### Changed — comprehensive package refresh (2026-08-09)

- **kitty 0.48.1 → 0.48.2** from the official `v0.48.2` tag. The existing
  hermetic `GOTOOLCHAIN=local`/GOPATH setup and its three packaged Go
  dependencies remain sufficient. The exact channel build completed and both
  `kitty` and `kitten` report 0.48.2.
- **glances 4.5.5 → 4.5.6** and its private core dependency
  **Pyinstrument 5.1.2 → 5.1.3**. Glances 4.5.6 addresses
  CVE-2026-68520, CVE-2026-68519, CVE-2026-68518, CVE-2026-62982, and
  CVE-2026-68517. The exact package build passes; `glances --version` reports
  4.5.6/PsUtil 7.2.2 and a bounded live `cpu.user,mem.percent` stdout check
  returned metrics. Pyinstrument remains private and does not add a channel
  export.
- **google-chrome-stable 150.0.7871.186 → 151.0.7922.108** (official `.deb`,
  real downloaded hash) and **ungoogled-chromium-bin 150.0.7871.186-1 →
  151.0.7922.108-1** (official PortableLinux x86_64 asset, real downloaded
  hash). Both exact builds pass; Google Chrome and ungoogled Chromium each
  report 151.0.7922.108 at runtime and are active in the Home profile.
- **LibreWolf 153.0-3 → 153.0.3-1**: Firefox 153.0.3, LibreWolf's
  153.0.3-1 source overlay, and l10n revision `6795ea14` are pinned together.
  The source assembler's Makefile matcher was updated for the current upstream
  assignment, after which the complete Firefox/overlay/l10n computed-origin
  source passed. The inherited release BuildID is replaced with the official
  `20260804215502`, and Firefox 153's raised minimums are supplied by private
  `rust-cbindgen` 0.29.4 and `nss-rapid` 3.126 packages. The exact `mach
  configure` accepts cbindgen, NSPR, and NSS; the full multi-hour, swap-backed
  LTO build passes. `librewolf --version` reports `Mozilla LibreWolf 153.0.3-1`,
  and both runtime INI files carry BuildID `20260804215502`.
- **sdb 2.4.8 → 2.5.0** and **radare2 6.1.8 → 6.2.0**. The exact channel
  builds and runtime checks pass with Guix's system Zydis/Zycore and channel
  SDB.
- **lf 41 → 42** (upstream tag `r42`). The package is now carried ahead of
  Guix with the release's exact seven-module private go.mod graph:
  `github.com/clipperhouse/uax29/v2` 2.7.0,
  `github.com/clipperhouse/displaywidth` 0.11.0,
  `github.com/gdamore/tcell/v3` 3.4.1, `github.com/fsnotify/fsnotify` 1.10.1,
  `golang.org/x/sys` 0.47.0, `golang.org/x/term` 0.45.0, and
  `golang.org/x/text` 0.40.0. The exact graph is integrated and test-green:
  UAX29's public-library tests, displaywidth's tests, the transitive dependency
  builds, and lf's full test suite all pass. These modules are deliberately not
  exported, so lf remains one public package and the channel index remains at
  51.
- Corrected project homepage metadata to the active public locations. Evelin
  and BTP retain their canonical Forgejo projects; Mirim, Torando, VaptVupt
  CLI/GUI, TurboRecorder, and Esquema point to their `berkeley` Codeberg
  mirrors. Vendored sources and offline-build policy are unchanged.
- An authoritative release audit covered every channel definition, including
  private dependencies and first-party packages. All packages outside this
  refresh are current except the documented source-built ungoogled Chromium
  147 fallback (the `-bin` package provides the current 151 engine): this
  explicitly includes Tor 0.4.9.11, Tor Browser
  15.0.19, Steam 1.0.0.87 (now the stable release), Rizin 0.9.1, and every
  first-party app. Tor Browser's engine, displayed version, fonts, and torrc
  are current/equivalent, but its inherited private l10n pins remain at the
  known-stale 15.0.14 revisions; see the README caveat. Automated updater
  output was only one input to this audit; it is not treated as build, runtime,
  or profile verification.
- Profile activation is complete. The Home profile carries Fish 4.8.1, Kitty
  0.48.2, Chrome 151.0.7922.108, ungoogled Chromium 151.0.7922.108, LibreWolf
  153.0.3-1, lf 42, and Tor Browser 15.0.19 (Firefox ESR 140.13.0;
  `BASE_BROWSER_VERSION = 15.0.19`). The direct user profile carries Fish
  4.8.1, LibreWolf 153.0.3-1, SDB 2.5.0, Radare2 6.2.0, and Glances
  4.5.6/PsUtil 7.2.2.

### Changed — latest-package refresh (2026-07-25)

- **fish 4.7.1 → 4.8.1** — converted the Guix re-export into a hermetic source
  package with an offline crate set matched to the release's Cargo.lock. The
  complete build passed **197/197 integration tests and 272 Cargo tests**,
  superseding the earlier cargo-input-regeneration deferral.
- **mtr 0.95 → 0.96** from the official release tarball. A fresh source audit
  confirmed that both `packet/utils.h` and `ui/utils.h` are present, so the
  earlier include-path deferral no longer applies; the inherited Guix recipe
  builds cleanly without a downstream patch.
- **sdb 2.4.2 → 2.4.8**, **radare2 6.1.4 → 6.1.8**, and **rizin 0.8.2 →
  0.9.1** — the reverse-engineering deferrals are resolved. Radare2 uses Guix's
  system Zydis/Zycore and the channel's current SDB (which supplies
  `sdb_rename`). Rizin's 0.9 Meson options were re-derived against Guix's system
  libraries; its offline bundled hash implementation avoids the incompatible
  system-OpenSSL SHA3 plugin naming. All three builds pass, including Rizin's
  complete test suite.
- **kitty 0.48.0 → 0.48.1** from the official `v0.48.1` tag. Its
  `go-github-com-emmansun-base64` dependency moves **0.9.0 → 0.10.0**, and
  `go-github-com-ebitengine-purego` moves **0.10.1 → 0.10.2**. Kitty names
  purego 0.10.1 in `go.mod`, but its Guix recipe builds in GOPATH mode; the
  compatible 0.10.2 source completed a full Kitty rebuild and version smoke
  test. The hermetic `GOTOOLCHAIN=local`/GOPATH policy is unchanged.
- **google-chrome-stable 150.0.7871.181 → 150.0.7871.186** (official `.deb`,
  real downloaded hash) and **ungoogled-chromium-bin 150.0.7871.128-1 →
  150.0.7871.186-1** (official PortableLinux x86_64 binary). The `.186-1` asset
  was published during the final validation sweep at 2026-07-25 15:50 UTC; its
  official API sha256 digest was verified, the package built, and
  `chromium --version` reports 150.0.7871.186.
- **evelin-bin 4.2.0 → 4.3.0** — re-vendored the official static-musl release
  tarball and verified its published sha256. The client is quiet by default and
  gains scp-like copy UX; protocol, key, and ticket formats do not change.
- **turborec 3.6.0 → 3.7.0** — re-vendored from the upstream tag. It adds
  automatic defaults, device/encoder validation, a Linux Pulse fallback, and
  cross-platform device, Unicode, multi-monitor, and window-capture reliability
  fixes; the existing Guix launcher inputs remain sufficient.
- **moneyprinterturbo 1.3.2 → 1.3.3** — re-vendored with the same explicit
  source whitelist and font-pruning policy. It adds voice preview,
  generated/matched/custom BGM modes, clip speed and transitions, recovery, and
  update notifications.
- All eleven user-facing package builds completed and were installed.
  Runtime/version smoke checks passed where applicable, and the explicit test
  suites above are green. The Home profile carries Fish 4.8.1, Kitty 0.48.1,
  Chrome 150.0.7871.186, Chromium 150.0.7871.186-1, and MoneyPrinterTurbo 1.3.3;
  the user profile carries Evelin 4.3.0, TurboRecorder 3.7.0, MTR 0.96, SDB
  2.4.8, Radare2 6.1.8, and Rizin 0.9.1.

### Fixed — torbrowser reports its real version (2026-07-23)
- **torbrowser now reports 15.0.19 instead of 15.0.14.** Guix's `make-torbrowser`
  bakes the *displayed* Tor Browser version from its own `%torbrowser-version`
  constant (15.0.14) into the `--with-base-browser-version` configure flag and
  `MOZ_BUILD_DATE` — independent of our `version` + `source` override — so the
  built browser ran the 15.0.19 engine (Firefox 140.13.0esr) but branded itself
  15.0.14. The recipe now also rewrites `--with-base-browser-version` → 15.0.19
  and `MOZ_BUILD_DATE` → the official 15.0.19 BuildID `20260720080000` (read from
  the upstream 15.0.19 bundle's `application.ini`). Full rebuild + reconfigure.
  Verified in the built `omni.ja` (`modules/AppConstants.sys.mjs`):
  `BASE_BROWSER_VERSION = 15.0.19`; reconfigured into the home profile so the
  running browser now reports **15.0.19 (based on Firefox 140.13.0esr)**.

### Changed — kitty 0.47.4 → 0.48.0 (2026-07-23)
- **kitty bumped to 0.48.0** (supersedes the "0.48.0 deferred" note below). The
  earlier "~10 new Go dependencies" estimate was the go.mod diff; kitty builds in
  **GOPATH mode**, where only *genuinely-imported* modules need packaging. 0.48
  imports exactly **one** new dep, `github.com/ebitengine/purego` 0.10.1 (call C
  from Go without cgo, used by the notify kitten) — now defined in
  `terminals.scm`. The other go.mod bumps ride on Guix's existing sources.
- **`GOTOOLCHAIN=local` build phase added.** 0.48's `go.mod` pins
  `toolchain go1.26.5`, so `go list -m` (run by kitty's `setup.py`) tries to
  download that toolchain and fails in the offline sandbox; forcing the local
  toolchain (1.26.x, compatible) keeps the build hermetic. Also imported
  `(guix gexp)` for the `modify-phases` gexp.
- **Source hash taken from Guix's own `git-fetch` of `v0.48.0`** (a `guix hash
  -rx` over a working tree can differ from the git-fetch fixed output). Built,
  installed into the home profile, `kitty --version` → **0.48.0**.

### Changed — full-update batch (2026-07-17)
- **google-chrome-stable 150.0.7871.128 → 150.0.7871.181** (real `.deb` hash;
  built).
- **librewolf 152.0.6-1 → 153.0-3** — **MAJOR** firefox 152 → 153 bump. Firefox
  153.0 source + codeberg 153.0-3 (recursive submodule `settings`) + l10n pin
  `e42882cf → 235fd5b0`. Source assembly verified (`guix build -S`); one stale
  `substitute*` anchor (`pk.asc` → `SIGNING_KEY`) is now a harmless no-op. The
  full compile runs against Guix's 152-era build args/toolchain — watch the
  first reconfigure for a build-time incompatibility.
- **torbrowser 15.0.18 → 15.0.19** — firefox ESR `140.12.0 → 140.13.0`, source
  `…-build3 → …-build2`; hash updated; source verified.
- **torbrowser-assets 15.0.18 → 15.0.19** — matches torbrowser; built.
- **tor: confirmed 0.4.9.11 is the newest tor that exists** (gitlab tags + dist
  both top out there — no 0.4.10 / alpha). No change needed; installed as-is.
- **kitty 0.48.0 deferred** — the go.mod diff showed ~10 new Go module bumps and
  the build failed at `go list -m`; kept at 0.47.4 for this batch. *(Superseded
  2026-07-23: the failure was the `toolchain go1.26.5` directive, not missing
  deps — in GOPATH mode only the one newly-imported module, `ebitengine/purego`,
  was needed. See the 2026-07-23 kitty entry above.)*
- Installed the latest of everything into the home profile via
  `guix home reconfigure` (torbrowser 15.0.19 is a multi-hour, swap-backed
  Firefox compile).

### Changed — version bumps (2026-07-17 batch)
- **evelin-bin 4.1.1 → 4.2.0** — re-vendored the official static-musl release
  tarball (verified against the release `SHA256SUMS`). 4.2.0 ships 7 static
  binaries (adds `ev`, `evelin-keyscan`, `evelin-multisig-verify`); layout
  unchanged so the `copy-build-system` install-plan is untouched. Built,
  run-verified (`evelin-client 4.2.0`), and installed into the profile.
- **google-chrome-stable 150.0.7871.124 → 150.0.7871.128** (real `.deb` hash;
  built).
- **ungoogled-chromium-bin 150.0.7871.114-1 → 150.0.7871.128-1** (newest
  official prebuilt portablelinux; built, `chromium --version` → 150.0.7871.128).
- **moneyprinterturbo: fixed the version field 1.3.4 → 1.3.2.** There is no
  upstream v1.3.4 (github's newest tag is v1.3.2, which the channel already
  ships); the `version` had been mistakenly bumped without a matching source,
  so the field is corrected to the real shipped/latest version.
- **Docs re-synced to torando-gui 1.3.4** (your 1.3.1–1.3.4 commits — Windows
  all-in-one + packaging fixes; the Linux channel build is unchanged). The full
  49-package README index was re-checked against the live recipes.

### Changed — version bumps (2026-07-15 batch)
- **google-chrome-stable 150.0.7871.114 → 150.0.7871.124** (real `.deb` hash;
  built).
- **librewolf 152.0.5-1 → 152.0.6-1** — firefox 152.0.6 source + codeberg
  152.0.6-1 hashes updated; l10n pin moved `6ee6f5c4 → e42882cf` (per
  `l10n-changesets.json`). Source assembly verified (`guix build -S`); full
  compile happens at reconfigure.
- **torbrowser 15.0.17 → 15.0.18** — source tarball `…-15.0-1-build2 →
  build3`; hash updated; source verified (compile deferred).
- **torbrowser-assets 15.0.17 → 15.0.18** — matches torbrowser; built.
- **mirim 1.0.0 → 1.1.0** (re-vendored). Upstream **changed the release
  layout**: the binaries moved from `bin/` to the archive root, and the tarball
  name dropped the `-bin` suffix (`mirim-1.1.0-x86_64-linux.tar.gz`), so the
  recipe's install-plan now maps `mirim`/`mirim-sign` from the root into `bin/`.
  1.1.0 also adds a `mirim-gui` binary — left unpackaged (it needs a graphical
  runtime not wired here). Verified against the release `SHA256SUMS`; built and
  run-verified (`mirim`, `mirim-sign` execute). Note: the README previously
  mislabelled mirim as "built from source" — it is a prebuilt-binary re-vendor
  (`copy-build-system` + patchelf), like `btp`/`evelin-bin`; corrected.

### Changed — turborec 3.6.0 (2026-07-13)
- **turborec 3.5.0 → 3.6.0** (re-vendored from tag `v3.6.0`, `1d033f3e`; on
  Codeberg + git.securityops.com.br + local). The `turborecorder` bash launcher
  gains **native Wayland capture via `wf-recorder`** plus a static-screen stop
  fix. `wf-recorder` is already pinned in the launcher's shim PATH (0.6.0), so
  no new input — recipe bump only. Built and run-verified (`turborec --version`
  → 3.6.0; `turborecorder` shim references the store `wf-recorder`).

### Changed — turborec 3.5.0 (2026-07-13)
- **turborec 3.4.0 → 3.5.0** (re-vendored from tag `v3.5.0`, `a42e979a`; on
  Codeberg + git.securityops.com.br + local). Adds a **webcam picture-in-picture
  overlay** (`record --camera DEVICE` + `--camera-size`/`--camera-position`,
  OBS-style) and **built-in mic noise suppression** (`--denoise
  off|light|medium|strong`, ffmpeg-native `afftdn` — no model file). Pure
  ffmpeg-filter work: no new external tool, same shim/PATH set — recipe bump
  only. Built and run-verified (`turborec --version` → 3.5.0; `record --help`
  exposes `--camera*` and `--denoise`).

### Changed — turborec 3.4.0 (2026-07-13)
- **turborec 3.3.0 → 3.4.0** (re-vendored from tag `v3.4.0`, `4acda876`; now
  published on both Codeberg and git.securityops.com.br). Upstream 3.4.0 is
  "self-contained Windows app + **security audit fixes**"; only the Linux
  `turborec.py` audit hardening (91 lines) is relevant here — the Windows/CI
  bits are inert on Guix. No new external tool (same ffmpeg/pactl/xrandr/
  xdpyinfo/wf-recorder/wlr-randr/sway/wmctrl/lspci shim set), recipe bump only.
  Built and run-verified (`turborec --version` → 3.4.0; `record --help` still
  exposes `--audio-channels`/`-R`/`--stream`).

### Changed — turborec 3.3.0 (2026-07-13)
- **turborec 3.2.0 → 3.3.0** (re-vendored from tag `v3.3.0`, verified identical
  to the published Codeberg copy `d86320a8`). Adds **live streaming**:
  `turborec record --stream KEY [--stream-url URL]` goes LIVE to YouTube (RTMPS
  ingest by default) or any RTMP endpoint instead of recording to a file, OBS
  style; plus adaptive quality and secret hardening for the stream key. Pure
  ffmpeg (RTMP output) — no new inputs, recipe bump only. Built and run-verified
  (`turborec --version` → 3.3.0; `record --help` shows `--stream`/`--stream-url`;
  shim PATH still pins ffmpeg/pactl/xrandr/xdpyinfo/wf-recorder/wlr-randr/sway/
  wmctrl/lspci). Note: at vendor time `v3.3.0` was on Codeberg but not yet on
  git.securityops.com.br — push the tag there for `./update-channel check`.

### Changed — re-exports bumped ahead of Guix (2026-07-13)
A full version audit (every channel package vs real upstream, not just Guix's
pins) found `torbrowser-assets` behind and several re-exports lagging Guix.
- **torbrowser-assets 15.0.16 → 15.0.17** — matches `torbrowser`; real bundle
  hash; fonts + torrc-defaults extract verified.
- **nmap 7.98 → 7.99**, **fping 5.3 → 5.5**, **hydra 9.6 → 9.7** — converted
  from Guix re-exports to inherit + version + source (real hashes). Built and
  run-verified (`nmap --version` → 7.99; `fping -v` → 5.5; `hydra` banner →
  v9.7). These now build from source at reconfigure instead of pulling Guix
  substitutes.
- Left tracking Guix (a clean version+source bump does not build): **mtr 0.96**
  (upstream moved `utils.h` without fixing `packet/` includes), **radare2
  6.1.8** (new `zydis` meson subproject not packaged in Guix), **rizin 0.9.1**
  (0.9 reworked meson options — inherited `-Duse_swift_demangler` removed),
  **fish 4.8.0** (Guix builds fish 4.x from a pinned ~120-crate `cargo-inputs`
  set; needs the whole set regenerated for 4.8.0's Cargo.lock).
  *Superseded on 2026-07-25: dedicated recipes now build MTR 0.96, Radare2
  6.1.8, Rizin 0.9.1, and Fish 4.8.1; see the current refresh entry above.*
- Confirmed already at latest upstream (audit): kitty, tor, torbrowser, openshot,
  glances, lynis, esquema, and all other re-exports (alacritty, emacs, mpv, vlc,
  keepassxc, ueberzugpp, lf, masscan, aircrack-ng, age, binwalk, whois, arp-scan,
  kismet, reaver, netdiscover, proxychains-ng) + the first-party apps.

### Changed — version bumps (2026-07-12 evening)
- **ungoogled-chromium-bin 150.0.7871.100-1 → 150.0.7871.114-1** — the `.114`
  prebuilt portablelinux release landed upstream (the source tag had run ahead
  for three days; the fixed checker flagged it only once the binary existed).
  Built and run-verified: `chromium --version` → `Chromium 150.0.7871.114`.
- **moneyprinterturbo 1.3.1 → 1.3.2** — re-vendored with the same prune policy
  (proprietary CJK fonts/docker/docs/tests/songs stripped; Charm kept; recipe
  adds wqy-zenhei). All recipe paths and `substitute*` patterns intact.
  `requirements.txt` changed upstream (streamlit 1.59.1, +streamlit-tour,
  `google.generativeai` → `google-genai` 2.11.0, +audioop-lts on py≥3.13) —
  these install in the launcher's first-run venv, so the recipe needs no input
  changes. Built; launcher VERSION → 1.3.2 verified.

### Changed — turborec 3.2.0 (2026-07-12)
- **turborec 3.1.0 → 3.2.0** (re-vendored from tag `v3.2.0`, verified identical
  to the published Codeberg copy). New `-R/--resolution`
  (native/720p/1080p/1440p/4k) on CLI + GUI Output dropdown + `resolution`
  config key: lanczos scaling with aspect preserved and padding to the exact
  standard frame — upscaling to 4k targets YouTube's higher quality/bitrate
  tier. Pure ffmpeg-filter work: no new inputs, recipe bump only. Built and
  run-verified (`turborec --version` → 3.2.0, `-R` present in help).
  Note: at vendor time the `v3.2.0` tag existed on Codeberg but not yet on
  git.securityops.com.br — push `main` + tag there for `./update-channel check`
  to read cleanly.

### Changed — vaptvupt 5.1.0 → 5.2.1 (2026-07-11/12)
- **vaptvupt(+gui) 5.0.0 → 5.1.0 → 5.2.0 → 5.2.1** (re-vendored per tag; docs
  catch-up entry — the recipe bumps shipped as they were tagged):
  - **5.1.0**: codec upgraded to VaptVupt 2.65.0 — the wrapper no longer
    force-enables `format_v2` (which had halved the extreme-mode text ratio)
    and block size scales with level for the large-window extreme parser
    (`--dedup` keeps a small block). GUI parses the CLI's carriage-return
    progress frames, so compress no longer looks stuck.
  - **5.2.0**: fixes the 5.1.0 GUI cross-thread crash (compress could close
    the app, hang, or corrupt the archive — worst on full-PQ): worker
    callbacks now run on the GUI thread via a `_Job` controller. Codec
    2.65.3 (~2× faster extreme, byte-identical output). libvuptsdk (renamed
    libzuptsdk) wired for `WITH_SDK` builds; the channel build stays
    source-only.
  - **5.2.1**: GUI Verify/Extract reads the archive header to auto-detect
    password/hybrid/full-PQ, applies the matching decrypt flag and guides the
    user on missing credentials; Verify runs in the background.
  - Wire format v1.6 throughout, interoperable with 5.0.x archives. Each step
    built + profile-verified (codec version reported; GUI `--selftest` OK;
    full-PQ compress round-trips byte-exact).
- Earlier same window: **vaptvupt-gui 5.0.0 fixes** — XWayland fallback (GUI
  now actually appears on Sway) and a crash on every compress/extract job
  completion.

### Changed — vaptvupt 5.0.0 (2026-07-10, security, BREAKING)
- **vaptvupt 4.2.1 → 5.0.0** and **vaptvupt-gui → 5.0.0** (re-vendored, same
  tarball). Upstream highlights:
  - **ML-KEM-768 is now genuinely FIPS 203-conformant** — earlier releases
    shipped round-3 CRYSTALS-Kyber under the "FIPS 203" label (secure, but not
    interoperable): transposed matrix-A sampling, round-3 KDF and the
    implicit-rejection domain fixed.
  - **BREAKING: `--pq`/`--pq-only` keys and archives from ≤ 4.2.1 no longer
    decrypt** (the KEM math changed). Regenerate keys and re-encrypt. Password
    mode and plain compression are unaffected; wire format stays v1.6.
  - Security hardening: `compress -p` data-loss guard, silent-plaintext guard,
    heap OOB read in the AVX2 decoder bounded, overflow-safe solid-mode bound,
    secret-wipe on hybrid-decrypt key-read error.
  - GUI reworked for source-only builds (build-aware Hybrid/Full-PQ selector,
    PQ-key auto-detect on Extract/Verify, thread-safety fixes).
  - Recipe: **openssl added as a native-input** so upstream's new
    `tests/test_mlkem_fips203.sh` cross-validates against OpenSSL 3.5.7's
    ML-KEM-768 *inside the build* instead of skipping — verified green
    (keygen byte-identical; encaps/decaps shared secrets match both ways).
    Full `--pq-only` keygen→encrypt→`info`→decrypt round-trip verified on the
    built package.

### Changed — vaptvupt 4.2.1 (2026-07-10)
- **vaptvupt 4.2.0 → 4.2.1** and **vaptvupt-gui → 4.2.1** (re-vendored, same
  tarball). Reader-side fix only, no wire-format change: `vaptvupt info`
  mislabelled full-PQ (`--pq-only`, envelope 0x06) archives as "PQ Hybrid
  (ML-KEM-768 + X25519)" because it only checked the generic PQ header flag;
  it now reads the real envelope type. Existing archives need no re-encryption.
  Built (`make check` green) and the fix run-verified: `info` on a fresh
  `--pq-only` archive reports "ML-KEM-768 only, no classical layer".

### Changed — vaptvupt 4.2.0 (2026-07-10, security)
- **vaptvupt 4.1.0 → 4.2.0** and **vaptvupt-gui 4.1.0 → 4.2.0** (re-vendored,
  same tarball). Upstream highlights:
  - **Security (critical): `--dedup` AES-256-CTR keystream reuse fixed** —
    dedup blocks all used sequence 0, collapsing the CTR nonce to one value
    across blocks (a many-time-pad). Blocks now carry a fresh random 128-bit
    nonce bound into the block MAC. **Re-encrypt any `--dedup` archives written
    by ≤ 4.1.0.** The new regression test (`tests/test_dedup_nonce.sh`) is part
    of `make check`, which this package runs in-build — verified green.
  - New pure post-quantum mode `--pq-only`: ML-KEM-768 (FIPS 203) as the sole
    KEM, no classical X25519 component (additive 0x06 envelope; keys via
    `keygen --pq-only`, not interchangeable with hybrid `--pq` keys). Hybrid
    `--pq` remains the recommended default.
  - `keygen --sdk`/`--box` on source-only builds now fail with a clear message.
  - Recipe unchanged apart from version/source; built and run-verified
    (`vaptvupt version` → 4.2.0, `--pq-only` present in help).

### Changed — version bumps (2026-07-09 batch)
- **google-chrome-stable 150.0.7871.46 → 150.0.7871.114** (dl.google.com `.deb`,
  real downloaded hash; built).
- **ungoogled-chromium-bin 149.0.7827.200-1 → 150.0.7871.100-1** (newest official
  prebuilt portablelinux release, published 2026-07-09; built,
  `chromium --version` → `Chromium 150.0.7871.100`).
- **librewolf 152.0.4-1 → 152.0.5-1** — firefox 152.0.5 source + codeberg tag
  hashes updated; the l10n pin moved `3a21e0c6 → 6ee6f5c4` (per
  `browser/locales/l10n-changesets.json`). Upstream diff touches only `version`
  and one nl locale file; the inline l10n-neuter `substitute*` still applies.
  Source assembly verified (`guix build -S librewolf`); full compile happens at
  reconfigure as usual.
- **turborec 3.0.0 → 3.1.0** (re-vendored; adds `--audio-channels`
  stereo/mono/left/right via an ffmpeg pan filter + GUI Channels dropdown and a
  23 fps preset; no new deps — built, `turborec --version` → 3.1.0).
- **vaptvupt 4.0.0 → 4.1.0** (re-vendored). Upstream went **source-only**: the
  vendored prebuilt SDK libraries (libzuptsdk / libpqvaptvupt) are gone,
  `--pq-sdk`/`--pq-box` are stubs now, password KDF defaults to PBKDF2-SHA256
  and the binary links only `-lm -lpthread`. Recipe drops the LDFLAGS/patchelf
  RUNPATH machinery and the openssl/argon2 inputs, and now RUNS `make check`
  (NIST/RFC crypto vectors + security-regression scripts) in-build — python
  added as native-input for the suite's version check. Built,
  `vaptvupt version` → 4.1.0.
- **vaptvupt-gui 1.3.0 → 4.1.0** — upstream versions the GUI with the CLI now;
  same tarball, all GUI paths unchanged (built).
- **moneyprinterturbo 1.3.0 → 1.3.1** (re-vendored with the same pruning policy:
  proprietary CJK fonts + docs/tests/docker files/songs stripped, Charm kept;
  new upstream files `cli.py`, `app/services/twelvelabs.py`, es/id i18n.
  `requirements.txt` unchanged, so the runtime venv is identical; the new
  `twelvelabs` pip extra is optional and unused unless configured. Launcher
  VERSION and docs updated; built).

### Added — containers
- **esquema 0.2.0** — new module `(securityops packages containers)`. A
  first-party, rootless, Guile-native Linux container runtime, built from
  source with `gnu-build-system`: `make` compiles the C core `libesquema.so`
  (hardening flags: FORTIFY, stack-protector/clash, full RELRO, NX,
  CF-protection) against **libseccomp**; the Guile modules install to
  `share/guile/site/3.0` and are byte-compiled to `lib/guile/3.0/site-ccache`
  (except `esquema-service.scm`, shipped as source since it imports `(guix …)`).
  The FFI loader is repointed at the store `libesquema.so` and
  `native-search-paths` export `GUILE_LOAD_PATH`/`GUILE_LOAD_COMPILED_PATH`, so
  `(use-modules (esquema runtime))` works once installed. Defence-in-depth:
  user/mount/pid/uts/ipc/net/cgroup namespaces, rootless uid/gid maps,
  `pivot_root`, full capability drop + securebits + `no_new_privs`, a seccomp
  allowlist with a stacked TIOCSTI/TIOCLINUX-kill filter, best-effort cgroup v2
  limits. Source vendored to `sources/esquema-0.2.0-src.tar.gz`. In-tree tests
  (functional/security/C-primitives/ASan) run green out of band; the build
  sandbox skips them (`#:tests? #f`, they need a userns + static shell + /proc).
  Verified: `guix build -L . esquema` succeeds; `esquema-init` → 42.

### Changed — version bumps (2026-06-30 batch)
- **tor 0.4.9.9 → 0.4.9.11** (applied via `./update-channel`).
- **steam 1.0.0.86 → 1.0.0.87** (Valve precise beta launcher; real hash; built).
- **google-chrome-stable 149.0.7827.155 → 150.0.7871.46** (`.deb`; built).
- **ungoogled-chromium-bin 149.0.7827.155-1 → 149.0.7827.200-1** (prebuilt; built,
  `chromium --version` → 149.0.7827.200).
- **torbrowser 15.0.16 → 15.0.17** — version-label only: 15.0.17 reuses the
  byte-identical 15.0.16 `src-firefox` tarball (same FFESR build, same hash), so
  the compiled binary is unchanged. `torbrowser-assets` left at 15.0.16.
- **turborec 2.2.0 → 3.0.0** — re-vendored from the forge `v3.0.0` tag; built &
  runs. v3.0.0 adds Wayland (wlroots) capture, so `wf-recorder` + `wlr-randr` +
  `sway` (`swaymsg`) + `wmctrl` are now in the inputs and the launcher shim PATH
  (the X11 path is unchanged).
- **librewolf 152.0.1-2 → 152.0.4-1** — applied. The real blocker was NOT
  `neterror.patch` (a misdiagnosis): it was guix's bundled
  `librewolf-neuter-locale-download.patch`, whose hunk context drifted when
  upstream 152.0.4 switched that script's downloader `wget` → `curl` (and dropped
  a block above it). Fixed by dropping the stale bundled patch and neutering the
  network l10n download inline via `substitute*` (resilient to that churn; the
  l10n still comes from the pinned `firefox-l10n` checkout, so nothing is lost and
  no patch is weakened). `guix build -S librewolf` assembles; full Firefox compile
  deferred to reconfigure as usual.

### Fixed
- **openshot 3.5.1 build.** The inherited check phase invoked `src/tests/
  query_tests.py`, removed in 3.5.1 (tests were split into `src/tests/test_*.py`),
  so the build failed in `check`. Disabled the stale test invocation
  (`#:tests? #f`; the inherited check phase guards on `tests?`); every other phase
  runs unchanged. `guix build -L . openshot` now succeeds.

### Added — security toolset
- **lynis 3.1.7** (guix 3.1.1) — added to `(securityops packages security)`,
  bumped ahead of Guix. Security auditing tool (pure shell): inherits Guix's
  package, overrides version + source (GitHub tag `3.1.7`, real `guix hash -rx`
  source hash), keeps Guix's snippet that strips the proprietary bundled plugins.
  Guix's arguments are inherited unchanged: the check phase runs Guix's separate
  `lynis-sdk` suite (pinned to the 3.1.1 release), which passes against 3.1.7, so
  the tests are kept. Verified: `guix build` succeeds (tests pass); `lynis show
  version` → 3.1.7.

### Added — monitoring
- **glances 4.5.5** (guix 4.3.0) — new module `(securityops packages monitoring)`.
  Cross-platform curses/web system monitor, built from the official `v4.5.5` git
  tag (`pyproject-build-system`, real `guix hash -rx` source hash), inheriting
  Guix's package and overriding version + source. Two 4.5.x deltas handled: the
  new core dep **`pyinstrument>=5.1.2`** is satisfied by a private bump of
  `python-pyinstrument` 5.1.1 → **5.1.2** (Guix's is one patch behind; tests +
  test-only inputs dropped for that transitive bump), and the 4.3.0 custom test
  entry (`unittest-core.py`) is gone in 4.5.x (tests moved to `tests/`), so tests
  are skipped. `orjson` is kept (optional fast-JSON glances still uses) and the
  weekly PyPI update-check stays disabled, as in Guix. Verified: `guix build`
  succeeds (pyproject sanity-check confirms all deps satisfied); `glances
  --version` → 4.5.5 (PsUtil 7.2.2); `glances --stdout cpu,mem` returns live data.

### Added — ungoogled-chromium (prebuilt, latest)
- **`ungoogled-chromium-bin` 149.0.7827.155-1.** New module
  `(securityops packages chromium)` packaging the official upstream **prebuilt**
  ungoogled-chromium portable Linux x86_64 binary, wrapped with nonguix's
  `chromium-binary-build-system` (patchelf onto the Guix glibc loader + library
  set; `#:validate-runpath? #f` because `chrome` links `libnss3.so` et al. which
  NSS installs under `lib/nss/`, resolved at runtime via the wrapper's
  `LD_LIBRARY_PATH`; no bundled `chrome-sandbox`, so Chromium uses the
  unprivileged user-namespace sandbox). Source fetched from GitHub (Tor-reachable)
  and **sha256-verified** against the upstream `ungoogled-chromium-binaries`
  metadata (`d66edf0a…587c1`). **Build-and-run verified:** `chromium --version` →
  `Chromium 149.0.7827.155`. Wired onto `PATH` in `home.scm` (replaces the
  source-built 147).
- **Why prebuilt:** a *from-source* bump is impossible on this Tor-only host —
  the Chromium "-lite" base tarball lives only on Google's `commondatastorage`
  GCS bucket, which **403-blocks every Tor exit** (verified across 6+ rotated
  circuits, incl. the `.hashes` file and guix's known-good 147 tarball; no Wayback
  copy). guix builds existing versions only via `bordeaux` substitutes, which do
  not exist for a new release. The source-built `ungoogled-chromium` (147) stays
  re-exported for the substitutable path.

### Changed — re-export
- **steam: bootstrap bumped 1.0.0.85 → 1.0.0.86.** nonguix pins Valve's
  `steam-launcher` bootstrap at 1.0.0.85 (Valve's `stable` apt suite); this
  channel now tracks the newest one Valve publishes (1.0.0.86 — client timestamp
  2026-06-09, scout runtime 1.0.20260430). Note 1.0.0.86 is from Valve's `beta`
  suite (the tarball's `debian/changelog` reads `steam (1:1.0.0.86) beta`; apt
  `dists/stable` is still 1.0.0.85) — a deliberate ahead-of-stable choice for the
  self-updating shim, consistent with picking newest-available elsewhere.
  `games.scm` no longer re-exports nonguix's `steam` verbatim: it
  rebuilds nonguix's steam container (`steam-container-for mesa`) around a
  version-bumped wrap-package, inheriting the FHS sandbox, library set and mesa
  driver unchanged. Real downloaded hash; built & verified. (The bootstrap is a
  thin shim the real client self-updates around, so this is mostly hygiene —
  but it is now genuinely the newest bootstrap.)

### Added — first-party apps
- **vaptvupt 4.0.0 (CLI)** and **vaptvupt-gui 1.3.0 (PySide6/Qt6)** — the
  post-quantum backup compressor, no longer deferred. Both build from ONE
  vendored release tarball (`sources/vaptvupt-4.0.0.tar.gz`): the CLI from source
  (C11 Makefile, `gnu-build-system`), with the prebuilt vendored libraries
  (`libzuptsdk`, `libpqvaptvupt`) relinked against the store's glibc/openssl/argon2
  via `LDFLAGS` + `patchelf`; the GUI installed with `copy-build-system`, its
  launcher pinning the matching CLI store path through `VAPTVUPT_BIN` so the two
  can never drift. Both verified to build (`vaptvupt`/`zupt`, `vaptvupt-gui`/`zupt-gui`).
- **turborec 2.2.0** — Turbo Recorder, the hardware-accelerated screen + audio
  recorder, no longer deferred (the forge key now grants read access). Built
  FROM SOURCE with `copy-build-system` from the vendored repo tarball
  (`sources/turborec-2.2.0-src.tar.gz`): `turborec.py` (pure-stdlib Python CLI +
  a Tkinter `gui` subcommand) and the `turborecorder` bash X11 launcher install
  under `lib/`, and self-contained `#!/bin/sh` shims in `bin/` pin the store
  `python3`/`bash` and prepend the store bins of the tools they exec — `ffmpeg`,
  `pactl` (pulseaudio), `xrandr`, `xdpyinfo`, `lspci`. The Tkinter GUI gets the
  python `tk` output (which carries `_tkinter.so`) on `PYTHONPATH`. Verified:
  `turborec --version` → 2.2.0; `--help` lists detect/devices/encoders/targets/
  gui/record; `import tkinter` works (Tk 8.6); `turborecorder` syntax-checks.

### Verified — Firefox-class packages compile on the live host now
- **librewolf 152.0.1-2 and torbrowser 15.0.16 fully compiled & run-verified**
  (full LTO). Previously these were source-assembled only — the full builds were
  blocked by RAM, not packaging. `gkrust` (the whole-program rust-LTO crate) is a
  single ~14 GiB rustc that OOM-kills a 15 GiB box at every `-j` (24 down to 1),
  with or without `--disable-lto`. The fix is **swap**: a 24 GiB `/var/swapfile`
  is now declared durably in `config-xlibre.scm` (`swap-devices`, layered over
  the existing 8 GiB zram). With it, `guix build --cores=4 librewolf` finishes
  cleanly and the browser launches. See README → LibreWolf caveat.

### Published & authenticated
- The channel is now public: official home **git.securityops.com.br** (cloned/pulled
  over HTTPS, no account) with mirrors on **Codeberg** and **GitHub**.
- **Every commit is GPG-signed** (ed25519 `0CFA 43B9 AA96 42EA AF2B  E983 C4C6
  61C9 ECFB 46E8`). Added **`.guix-authorizations`** (the maintainer key as the
  sole signer) and a channel **`(introduction …)`** so `guix pull` authenticates
  the full history; `.guix-channel` `url` now points at the forge.

### Docs
- Gave **0.2.2** (LibreWolf 152.0.1-2) its own heading — it was folded under
  0.3.0. Added public clone / signature-verification / troubleshooting sections,
  and corrected the security-toolset note (`nmap` 7.98→7.99, `fping` 5.3→5.5 lag
  upstream; not all re-exports are current).

## [0.3.3] — 2026-06-23

### Changed — first-party app
- **torando-gui 1.0.1 → 1.1.0.** Re-vendored the 1.1.0 source snapshot
  (`sources/torando-gui-1.1.0-src.tar.gz`); the package definition is otherwise
  unchanged (still source-built, self-contained shims/unit). Upstream 1.1.0:
  - **Fixes the connectivity-breaking bugs**: the killswitch no longer drops the
    torified user's loopback (5→7 rules, `127.0.0.0/8` exempt); `resolv.conf` is
    written world-readable (0644, not 0600) so DNS doesn't break for the
    non-root user; DNS is never stranded (rollback on failed connect, startup
    auto-recovery, `torando-guid --restore-dns`).
  - **Native desktop app**: `torando-gui` opens a real GTK4 + WebKitGTK window,
    falling back to the browser if that stack isn't present. The daemon needs
    neither, so they are NOT package inputs — add `gtk webkitgtk
    python-pygobject` to your profile for the native window.

### Verified
- `guix build -L . torando-gui` builds 1.1.0; `guix package -L . -i torando-gui`
  upgrades the profile; `torando-guid --version` → 1.1.0, `--restore-dns` flag
  present, daemon serves in `--mock` mode. Upstream non-server suite passes.

## [0.3.2] — 2026-06-23

Make the torando-gui Shepherd service turnkey on Guix System.

### Changed — `(securityops services torando)`
- Added a **`seed-config`** field and an `activation-service-type` extension:
  on first activation the service writes `/etc/torando-gui/config.json` (a
  writable file, not a store symlink — only if absent, so later GUI changes
  persist) with `{"manage_torrc": false, "dns_port": 5353}`. This is exactly
  what the daemon needs on Guix, where `tor-service-type` owns the read-only
  `/etc/tor/torrc` and listens on DNSPort 5353 — so it works out of the box
  with no manual GUI toggling. `seed-config` is a JSON string (default above)
  or `#f` to seed nothing.

### Verified
- `guix system build -n` over `operating-system`s that include
  `(service torando-gui-service-type)` evaluates with the activation extension
  lowered (validated against the live `config-xlibre.scm` and `config-sway.scm`,
  both of which already match: TransPort 9040 / SocksPort 9050 / ControlPort
  9051 / DNSPort 5353).

## [0.3.1] — 2026-06-23

Make torando-gui usable on **Guix System**, which runs daemons under the GNU
Shepherd (not systemd).

### Added — service
- **`(securityops services torando)`** — a native Shepherd service type,
  `torando-gui-service-type`, with a `torando-gui-configuration` record
  (`package`, `host`, `port`, `config-file`, `extra-options`). It runs
  `torando-guid` as root via `make-forkexec-constructor` (foreground; clean
  `SIGTERM` stop), requires `networking`, logs to `/var/log/torando-gui.log`,
  and extends `profile-service-type` so the launcher/daemon land on `PATH`. The
  package's systemd unit is inert on Guix; this replaces it.

### Verified
- `(securityops services torando)` loads; the service-type and config record
  instantiate; `guix system build -L . -n` over a minimal `operating-system`
  that includes `(service torando-gui-service-type)` evaluates the full system
  derivation graph successfully (the service lowers and its Shepherd
  `networking` requirement resolves).

### Docs
- README gains a "Running torando-gui as a Shepherd service" section with the
  `config.scm` snippet and the Guix caveat (`/etc/tor/torrc` is a read-only
  store symlink, so disable in-GUI torrc management and let `tor-service-type`
  own Tor).

## [0.3.0] — 2026-06-23

A new first-party app: **torando-gui**, the loopback web GUI + root daemon that
routes one local user's egress through Tor (transparent proxy + killswitch).

### Added — first-party app
- **torando-gui 1.0.1** — pure-Python (stdlib only), so it is built **from
  source** with `copy-build-system` (no compile, no patchelf). The 1.0.1 source
  snapshot is vendored at
  `securityops/packages/sources/torando-gui-1.0.1-src.tar.gz` and referenced via
  `local-file` (vendored so the channel builds with no network). A `wrap-shims` phase makes the package
  **self-contained**: both shims are rewritten to call the store `python3` and
  prepend the store bins of the tools the root daemon execs (`iptables`,
  `chattr` via `e2fsprogs`, `tor`), and the installed systemd unit is pointed at
  the store binary instead of `/usr/bin`. Ships the daemon, launcher, systemd
  unit, polkit policy, desktop entry and docs. Added imports for
  `(gnu packages python)`, `(gnu packages tor)` and `(gnu packages linux)` to
  `apps.scm`.

### Upstream (the torando-gui repo, vendored here at 1.0.1)
- 1.0.0 → 1.0.1 robustness/correctness pass: failed connect rolls back the
  `resolv.conf` pin; durable atomic writes (`fsync`); corrupt GeoIP DB no longer
  crashes; `torrc` keeps a single managed block; plain-COOKIE Tor control auth;
  `HEAD`/SSE and query-token hardening; `e2fsprogs` declared as a dependency.

### Verified
- `guix build -L . torando-gui` builds; `guix package -L . -i torando-gui`
  installs into the profile; `torando-guid --version` → 1.0.1 and the daemon
  serves the token-gated loopback UI in `--mock` mode. The upstream test-suite
  passes (80 tests).

## [0.2.2] — 2026-06-22

LibreWolf bumped to the latest upstream (the last curated app still behind), and
a decision recorded on ungoogled-chromium.

### Added — version bump (verified source)
- **librewolf 151.0.4-1 → 152.0.1-2** — new module
  `securityops/packages/librewolf.scm` vendors guix's *private*
  `make-librewolf-source` machinery (firefox-source / librewolf-source /
  computed-origin / firefox-l10n) and then **inherits** guix's `librewolf`,
  overriding only `version` + `source` (same pattern as `torbrowser`).
  Hashes fetched + the **computed-origin source assembled successfully**
  (`guix build -S librewolf` → `librewolf-152.0.1-2.source.tar.zst`):
  - firefox 152.0.1 source `0ppi08ajg00mb0qdlfffnw15mvkfx8xi79ys62ijbpzh0jykgw5z`
  - librewolf/source `152.0.1-2` `0wbisx3yvg7g4d09azgksz3yaf7n12xqa0v4dy9hnplwxcxixgda`
  - firefox-l10n `@9929bc50` `1ka78jhbhgvxby29q7ni5lim5c4977qdixd50cylnvb4807cli6l`
    (the `revision` from `firefox-152.0.1/browser/locales/l10n-changesets.json`).
  The full Firefox compile is deferred to reconfigure (like torbrowser).
- Wired `so:librewolf` into `~/.config/guix/home.scm` (2 sites) and
  `config-xlibre.scm` (browser list); the `BROWSER=librewolf` env var is a
  binary name on `PATH`, unchanged.

### Decision — ungoogled-chromium 147 → 149 DEFERRED
> **Superseded** in `[Unreleased]`: the latest ungoogled-chromium now ships as the
> prebuilt `ungoogled-chromium-bin` 149.0.7827.155-1 (a from-source bump turned out
> to be not just heavy but *impossible* over Tor — Google's GCS 403-blocks the base
> tarball). The note below is the point-in-time 0.2.2 record.
- A source bump is guix-maintainer-level: the source is assembled in-module from
  a chromium "-lite" tarball + version-pinned ungoogled/debian patch repos + a
  hand-picked patch subset, then a multi-hour / ~30GB-RAM compile that can't be
  verified here. Groundwork recorded in `browsers.scm`: upstream tags exist and
  all 18 of guix's selected debian patches are still present at
  `debian/149.0.7827.155-1`. `google-chrome-stable` 149 already covers a current
  Chromium engine. Re-exported at guix's 147 until guix proper advances.

### Verified
- `guix build -L . -n librewolf` evaluates; `guix build -L . -S librewolf`
  assembles the source. `guix system build -n` / `guix home build -n` evaluate
  with `so:librewolf` 152.0.1-2 resolved.

## [0.2.1] — 2026-06-22

Re-validation pass plus the one upstream change since 0.2.0, and wiring the
curated set into the live `/etc/config.scm` and `~/.config/guix/home.scm`.

### Changed — version bump (verified hash)
- **mullvad-vpn-desktop 2026.2 → 2026.3** — Mullvad's published *stable* desktop
  release as of 2026-06-22: the `mullvad.net/download/app/deb/latest` redirect
  resolves to `.../releases/2026.3/MullvadVPN-2026.3_amd64.deb`, and GitHub tag
  `2026.3` is a non-beta release (2026.4+ are not yet promoted). Source still
  `cdn.mullvad.net`; sha256 `1jhsjf707mv3i29i1r62cb6dml5n4n2s48h9as40d1w0mrryxiiq`
  fetched + matched via `guix build -S mullvad-vpn-desktop`.

### Verified — re-checked against upstream (2026-06-22), all still latest
- `kitty` 0.47.4, `tor` 0.4.9.9, `torbrowser` 15.0.16 / `torbrowser-assets`
  15.0.16, `openshot` 3.5.1, `google-chrome-stable` 149.0.7827.155 — confirmed
  still the newest upstream releases, no bump needed. The channel remains ahead
  of the pinned guix/nonguix (d1e9e23: kitty 0.46.2, tor 0.4.9.8, torbrowser
  15.0.14, google-chrome 148.0.7778.215).

### Wired into the live configs (consumers of the channel)
- `/etc/config.scm` (= `guix-config/predator-helios-intel/config-xlibre.scm`)
  and `~/.config/guix/home.scm` now take the curated apps that are *ahead* of
  guix/nonguix from this channel, imported behind a `so:` prefix so the bare
  upstream bindings stay available: `so:kitty` + `so:tor` (both configs),
  `so:torbrowser` + `so:google-chrome-stable` (home), and
  `mullvad-daemon-service-type` is pointed at `so:mullvad-vpn-desktop` (2026.3)
  so the running daemon — not just the profile entry — is the latest.
- Validated: `guix system build -n` and `guix home build -n` both evaluate with
  the channel on the load path (only new build: `mullvad-vpn-desktop-2026.3`).

## [0.2.0] — 2026-06-21

First-party applications from `git.securityops.com.br/cristiancmoises` and a curated
security toolset. To keep the channel self-contained (it builds with no network),
app sources/artifacts are **vendored** into `packages/sources/` and referenced
via `local-file`.

### Added — first-party apps
- **evelin-bin 4.1.1** — official static-musl release tarball (copy-build-system);
  builds & runs.
- **btp 0.7** — built from source (`cargo build --release`, `btpctl` + `btpd`);
  dynamic binaries patchelf'd onto Guix `glibc`/`gcc:lib`; builds & runs.
- **mirim 1.0.0** — built from source (`mirim` + `mirim-sign`); compiles under
  Guix's Rust 1.93 despite the repo's 1.96 pin; same patchelf vendor as btp.

### Added — security toolset (`security.scm`, re-exports)
- nmap, masscan, arp-scan, netdiscover, fping, mtr, whois, proxychains-ng,
  aircrack-ng, reaver, kismet, hydra, radare2, rizin, binwalk, age.

### Pending / known
- **vaptvupt 2.2.3** — C core + Python GUI AppImage; deferred (cleanest as the
  official `.AppImage` artifact). _(Since added from source as **vaptvupt 4.0.0**
  + **vaptvupt-gui 1.3.0** — see [Unreleased].)_
- **turborec** — deploy key not authorized to read the repo; skipped.
- ~28 security tools not yet in Guix listed as TODO in README (sqlmap, ffuf,
  gobuster, mitmproxy, sleuthkit, volatility3, …).

## [0.1.0] — 2026-06-21

Initial release. Curated latest-version packaging of the securityops
workstation's most-used applications, built and verified against Guix commit
`d1e9e23` on host `predator-helios-intel`. Channel depends on `nonguix`.

### Added — version bumps ahead of Guix/nonguix (real, downloaded hashes)
- **kitty 0.47.4** (guix 0.46.2) — git `v0.47.4`; inherits upstream origin.
- **tor 0.4.9.9** (guix 0.4.9.8) — dist.torproject.org tarball.
- **torbrowser 15.0.16** (guix 15.0.14), latest *stable* — source build from
  `src-firefox-tor-browser-140.12.0esr-15.0-1-build2`; inherits guix's
  `mozilla-build-system` (assets/l10n/build-date stay at the 15.0.14 baseline —
  see README → Caveats).
- **torbrowser-assets 15.0.16** — provided standalone (guix keeps its copy
  private).
- **openshot 3.5.1** (guix 3.4.0) — git `v3.5.1`.
- **google-chrome-stable 149.0.7827.155** (nonguix 148.0.7778.215) — official
  `.deb` via nonguix's `make-google-chrome`.
- **mullvad-vpn-desktop 2026.2** (small-guix 2025.8) — vendored from small-guix
  (build phases bake `version`, so inherit would break the build); source moved
  to `cdn.mullvad.net`; x86_64-only.

### Added — re-exports (already latest; track upstream automatically)
- `alacritty` 0.17.0, `fish` 4.7.1, `emacs` 30.2, `emacs-pgtk` 30.2,
  `mpv` 0.41.0, `vlc` 3.0.23, `keepassxc` 2.7.12, `ueberzugpp` 2.9.10,
  `lf` 41, `steam` (self-updating bootstrap).

### Known limitations (re-exported at guix's version; upstream is newer)
- **librewolf** 151.0.4-1 (upstream 152.0.1-2) — private source builder; bump
  needs vendoring + a ~500MB Firefox source (recipe in README).
- **ungoogled-chromium** 147 (upstream 149) — multi-GB source / many-hour
  compile; out of scope.

### Added — channel infrastructure & docs
- `.guix-channel` (with `nonguix` dependency), `etc/news.txt`,
  `.dir-locals.el` (Guix house style), `.gitignore`, GPL-3.0-or-later `LICENSE`.
- `README.md` and this `CHANGELOG.md` document installation and releases.

### Verified
- Channel evaluates: `guix build -L . [-L <nonguix>] -n` over all packages — no errors.
- Source hashes fetch + match: `guix build -L . -S` for all seven bumped packages.
- Full compiles deferred to `guix pull` / reconfigure (depth: verified hashes + evaluate).
