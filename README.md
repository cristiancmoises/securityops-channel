# SecurityOps channel

A personal GNU Guix channel for workstation applications and security tools.

A big thank you to the GNU Guix project and its maintainers, and to everyone
who writes and maintains the packages this channel reuses — from the Guix and
nonguix collections to every upstream author whose software gets packaged
here. This channel simply wouldn't exist without that work.

[Português (Brasil)](README.pt-BR.md)

## At a glance

| Item | Status |
|---|---|
| Package definitions | Workstation tools, electronics, remote desktop, monitoring, digital identity and XLibre drivers |
| Dependencies | GNU Guix and nonguix; XLibre packaging is included |
| Validation | Package tests and [usage limits](docs/usage.md); system activation requires a separate reconfiguration |
| Authentication | Signed commits and a pinned channel introduction |

## Security and productivity highlights

The channel includes Burp Suite 2026.10.1 for HTTP interception and application
testing, ZAP 2.17.1 (`zaproxy`) for web application security testing, and
Maltego 4.14.0 for link analysis and investigation workflows.
Those security packages are accompanied by a complete ArtCraft productivity
suite: CADCraft, DeckCraft, DesignCraft, EffectCraft, FigCraft, FilmCraft,
GridCraft, LightCraft, PdfCraft, PhotoCraft, SoundCraft, VectorCraft and
WordCraft. The [file import guide](docs/usage.md#artcraft-file-imports)
covers supported workflows. Package versions appear in the catalog below.

## Complete package catalog

This table lists every exported package. The build farm evaluates the
entries marked `x86_64-linux`. Entries marked `Other target` cover ARM,
i686 or PowerPC.

Glances follows upstream release `v5.0.1`. Its CLI and Python package metadata report `5.0.1`. [Upstream release](https://github.com/nicolargo/glances/releases/tag/v5.0.1)

<!-- package-catalog:start -->

| Module | Guix export | Package | Version | Build farm |
|---|---|---|---|---|
| `security` | `age` | `age` | 1.4.0 | x86_64-linux |
| `security` | `aircrack-ng` | `aircrack-ng` | 1.7 | x86_64-linux |
| `terminals` | `alacritty` | `alacritty` | 0.17.0 | x86_64-linux |
| `arduino` | `arduino-ide` | `arduino-ide` | 2.3.11 | x86_64-linux |
| `reporting` | `arelle` | `arelle` | 2.48.1 | x86_64-linux |
| `security` | `arp-scan` | `arp-scan` | 1.10.0 | x86_64-linux |
| `ausweisapp` | `ausweisapp` | `ausweisapp` | 2.6.1 | x86_64-linux |
| `autofirma` | `autofirma` | `autofirma` | 1.9 | x86_64-linux |
| `security` | `binwalk` | `binwalk` | 3.1.0 | x86_64-linux |
| `applications` | `btp` | `btp` | 0.7 | x86_64-linux |
| `burpsuite` | `burpsuite` | `burpsuite` | 2026.10.1 | x86_64-linux |
| `cadcraft` | `cadcraft` | `cadcraft` | 0.21.0 | x86_64-linux |
| `river` | `channel-river-input` | `channel-river-input` | 0.5.1 | x86_64-linux |
| `deckcraft` | `deckcraft` | `deckcraft` | 0.20.0 | x86_64-linux |
| `designcraft` | `designcraft` | `designcraft` | 0.22.0 | x86_64-linux |
| `digidoc4` | `digidoc4` | `digidoc4` | 4.11.2 | x86_64-linux |
| `containers` | `docker-cli-latest` | `docker-cli` | 29.9.3 | x86_64-linux |
| `containers` | `docker-latest` | `docker` | 29.9.3 | x86_64-linux |
| `effectcraft` | `effectcraft` | `effectcraft` | 0.26.0 | x86_64-linux |
| `belgian-eid` | `eid-mw` | `eid-mw` | 5.1.31 | x86_64-linux |
| `matlivre` | `emacs-matlibre` | `emacs-matlibre` | 0.1.0 | x86_64-linux |
| `emacs` | `emacs-pgtk` | `emacs-pgtk` | 31.1 | x86_64-linux |
| `emacs` | `emacs` | `emacs` | 31.1 | x86_64-linux |
| `brazil-tax` | `esocial-communication-schemas` | `esocial-communication-schemas` | 1.6 | x86_64-linux |
| `brazil-tax` | `esocial-schemas` | `esocial-schemas` | 1.3-20260701 | x86_64-linux |
| `containers` | `esquema` | `esquema` | 0.3.0 | x86_64-linux |
| `applications` | `evelin-bin` | `evelin-bin` | 4.4.0 | x86_64-linux |
| `video` | `ffmpeg-8-nvidia-new-feature` | `ffmpeg-8-nvidia-new-feature` | 8.1.3 | x86_64-linux |
| `video` | `ffmpeg-nvidia-new-feature` | `ffmpeg-nvidia-new-feature` | 9.0.2 | x86_64-linux |
| `video` | `ffmpeg-vvdec` | `ffmpeg-vvdec` | 9.0.2 | x86_64-linux |
| `video` | `ffmpeg` | `ffmpeg` | 9.0.2 | x86_64-linux |
| `figcraft` | `figcraft` | `figcraft` | 0.20.0 | x86_64-linux |
| `wazuh-search` | `wazuh-filebeat` | `filebeat` | 7.10.2-2 | x86_64-linux |
| `filmcraft` | `filmcraft` | `filmcraft` | 0.21.1 | x86_64-linux |
| `shells` | `fish` | `fish` | 4.9.3 | x86_64-linux |
| `fonts` | `font-securityops` | `font-securityops` | 0.2.2 | x86_64-linux |
| `river` | `foot-latest` | `foot` | 1.28.0 | x86_64-linux |
| `security` | `fping` | `fping` | 5.6 | x86_64-linux |
| `river` | `fuzzel-latest` | `fuzzel` | 1.15.0 | x86_64-linux |
| `xmonad` | `ghc-xmonad-contrib` | `ghc-xmonad-contrib` | 0.18.2 | x86_64-linux |
| `monitoring` | `glances` | `glances` | 5.0.1 | x86_64-linux |
| `terminals` | `go-github-com-ebitengine-purego` | `go-github-com-ebitengine-purego` | 0.11.3 | x86_64-linux |
| `terminals` | `go-github-com-emmansun-base64` | `go-github-com-emmansun-base64` | 0.11.0 | x86_64-linux |
| `terminals` | `go-github-com-kovidgoyal-go-shm-v2` | `go-github-com-kovidgoyal-go-shm-v2` | 2.0.1 | x86_64-linux |
| `terminals` | `go-github-com-sgtdi-fswatcher` | `go-github-com-sgtdi-fswatcher` | 1.3.0 | x86_64-linux |
| `browsers` | `google-chrome-stable` | `google-chrome-stable` | 159.0.8154.112-1 | x86_64-linux |
| `gridcraft` | `gridcraft` | `gridcraft` | 0.20.0 | x86_64-linux |
| `guix-install` | `guix-install` | `guix-install` | 0.5.6 | x86_64-linux |
| `xsearch` | `guix-xsearch` | `guix-xsearch` | 2.3-0.1af46e0 | x86_64-linux |
| `applications` | `guixvis` | `guixvis` | 0.10.0 | x86_64-linux |
| `security` | `hydra` | `hydra` | 9.9 | x86_64-linux |
| `icp-brasil-chain` | `icp-brasil-ca-data` | `icp-brasil-ca-data` | 2026.08.26 | x86_64-linux |
| `icp-brasil` | `icp-brasil-roots` | `icp-brasil-roots` | 2026.10.05 | x86_64-linux |
| `utils` | `keepassxc` | `keepassxc` | 2.8.0 | x86_64-linux |
| `security` | `kismet` | `kismet` | 2026.10.R1 | x86_64-linux |
| `terminals` | `kitty` | `kitty` | 0.51.1 | x86_64-linux |
| `einvoicing` | `kosit-validator` | `kosit-validator` | 1.6.3 | x86_64-linux |
| `webpki` | `lacuna-webpki` | `lacuna-webpki` | 2.16.0 | x86_64-linux |
| `utils` | `lf` | `lf` | 42 | x86_64-linux |
| `eid` | `libdigidocpp-acceptance` | `libdigidocpp-acceptance` | 4.5.2 | x86_64-linux |
| `eid` | `libdigidocpp` | `libdigidocpp` | 4.5.2 | x86_64-linux |
| `river` | `libevdev-latest` | `libevdev` | 1.14.0 | x86_64-linux |
| `river` | `libinput-minimal-latest` | `libinput-minimal` | 1.32.0 | x86_64-linux |
| `electronics` | `libngspice` | `libngspice` | 47 | x86_64-linux |
| `video` | `libopenshot` | `libopenshot` | 1.3.0 | x86_64-linux |
| `video` | `libopenshot-audio` | `libopenshot-audio` | 1.2.0 | x86_64-linux |
| `browsers` | `librewolf` | `librewolf` | 162.0.1-1 | x86_64-linux |
| `river` | `libxkbcommon-latest` | `libxkbcommon` | 1.13.2 | x86_64-linux |
| `lightcraft` | `lightcraft` | `lightcraft` | 0.23.0 | x86_64-linux |
| `linux-libre-7-2-11` | `linux-libre-7.2.11` | `linux-libre` | 7.2.11 | x86_64-linux |
| `security` | `lynis` | `lynis` | 3.1.7 | x86_64-linux |
| `river` | `mako-latest` | `mako` | 1.11.0 | x86_64-linux |
| `maltego` | `maltego` | `maltego` | 4.14.0 | x86_64-linux |
| `security` | `masscan` | `masscan` | 1.3.2 | x86_64-linux |
| `matlivre` | `matlivre` | `matlivre` | 0.2.1 | x86_64-linux |
| `applications` | `mirim` | `mirim` | 1.1.1 | x86_64-linux |
| `applications` | `moneyprinterturbo` | `moneyprinterturbo` | 1.3.10 | x86_64-linux |
| `video` | `mpv` | `mpv` | 0.42.0 | x86_64-linux |
| `security` | `mtr` | `mtr` | 0.96 | x86_64-linux |
| `vpn` | `mullvad-vpn-desktop` | `mullvad-vpn-desktop` | 2026.6 | x86_64-linux |
| `security` | `netdiscover` | `netdiscover` | 0.21 | x86_64-linux |
| `electronics` | `ngspice` | `ngspice` | 47 | x86_64-linux |
| `security` | `nmap` | `nmap` | 7.993 | x86_64-linux |
| `video` | `nv-codec-headers` | `nv-codec-headers` | 13.1.15.0 | x86_64-linux |
| `nvidia` | `nvda-new-feature` | `nvda` | 615.78.08 | x86_64-linux |
| `nvidia` | `nvidia-driver-new-feature` | `nvidia-driver-new-feature` | 615.78.08 | x86_64-linux |
| `nvidia` | `nvidia-firmware-new-feature` | `nvidia-firmware-new-feature` | 615.78.08 | x86_64-linux |
| `nvidia` | `nvidia-module-new-feature` | `nvidia-module-new-feature` | 615.78.08 | x86_64-linux |
| `java` | `openjdk21-latest` | `openjdk` | 21.0.13.1 | x86_64-linux |
| `openpace` | `openpace` | `openpace` | 1.1.4 | x86_64-linux |
| `video` | `openshot` | `openshot` | 4.3.0 | x86_64-linux |
| `pdfcraft` | `pdfcraft` | `pdfcraft` | 0.23.2 | x86_64-linux |
| `phive` | `phive` | `phive` | 12.2.0 | x86_64-linux |
| `photocraft` | `photocraft` | `photocraft` | 0.24.6 | x86_64-linux |
| `audio` | `pipewire-latest` | `pipewire` | 1.6.12 | x86_64-linux |
| `containers` | `podman-latest` | `podman` | 6.2.0 | x86_64-linux |
| `security` | `proxychains-ng` | `proxychains-ng` | 4.18 | x86_64-linux |
| `security` | `radare2` | `radare2` | 6.2.6 | x86_64-linux |
| `security` | `reaver` | `reaver` | 1.6.6 | x86_64-linux |
| `river` | `river-xmonad-runtime` | `river-xmonad-runtime` | 0.4.8 | x86_64-linux |
| `security` | `rizin` | `rizin` | 0.9.1 | x86_64-linux |
| `remote-desktop` | `rustdesk-server` | `rustdesk-server` | 1.1.16 | x86_64-linux |
| `remote-desktop` | `rustdesk` | `rustdesk` | 1.5.5 | x86_64-linux |
| `security` | `sdb` | `sdb` | 2.6.4 | x86_64-linux |
| `terminals` | `shader-slang-bin` | `shader-slang-bin` | 2026.20 | x86_64-linux |
| `soundcraft` | `soundcraft` | `soundcraft` | 0.21.0 | x86_64-linux |
| `nvidia` | `steam-nvidia-new-feature` | `steam` | 1.0.0.87 | x86_64-linux |
| `games` | `steam` | `steam` | 1.0.0.87 | x86_64-linux |
| `river` | `swaybg-latest` | `swaybg` | 1.2.2 | x86_64-linux |
| `river` | `swaylock-latest` | `swaylock` | 1.8.6 | x86_64-linux |
| `tor` | `tor` | `tor` | 0.4.9.18 | x86_64-linux |
| `applications` | `torando-gui` | `torando-gui` | 1.4.2 | x86_64-linux |
| `torando` | `torando` | `torando` | 2.0.2 | x86_64-linux |
| `tor` | `torbrowser-assets` | `torbrowser-assets` | 16.0.4 | x86_64-linux |
| `tor` | `torbrowser` | `torbrowser` | 16.0.4 | x86_64-linux |
| `applications` | `turborec-nvidia-new-feature` | `turborec-nvidia-new-feature` | 3.10.4 | x86_64-linux |
| `applications` | `turborec` | `turborec` | 3.10.4 | x86_64-linux |
| `utils` | `ueberzugpp` | `ueberzugpp` | 2.9.11 | x86_64-linux |
| `browsers` | `ungoogled-chromium-bin` | `ungoogled-chromium-bin` | 159.0.8154.112-1 | x86_64-linux |
| `browsers` | `ungoogled-chromium` | `ungoogled-chromium` | 156.0.8078.47-1 | x86_64-linux |
| `vectorcraft` | `vectorcraft` | `vectorcraft` | 0.25.3 | x86_64-linux |
| `video` | `vlc` | `vlc` | 3.0.24 | x86_64-linux |
| `video` | `vvdec` | `vvdec` | 3.2.1 | x86_64-linux |
| `river` | `wayland-protocols-latest` | `wayland-protocols` | 1.49 | x86_64-linux |
| `river` | `wayland-latest` | `wayland` | 1.26.0 | x86_64-linux |
| `wazuh` | `wazuh-agent` | `wazuh-agent` | 4.14.10 | x86_64-linux |
| `wazuh-search` | `wazuh-dashboard` | `wazuh-dashboard` | 4.14.10-1 | x86_64-linux |
| `wazuh-search` | `wazuh-indexer` | `wazuh-indexer` | 4.14.10-1 | x86_64-linux |
| `wazuh` | `wazuh-manager` | `wazuh-manager` | 4.14.10 | x86_64-linux |
| `video` | `wf-recorder-nvidia-new-feature` | `wf-recorder-nvidia-new-feature` | 0.6.0 | x86_64-linux |
| `applications` | `whatsappel` | `whatsappel` | 3.3.1 | x86_64-linux |
| `security` | `whois` | `whois` | 5.6.6 | x86_64-linux |
| `audio` | `wireplumber-latest` | `wireplumber` | 0.5.19 | x86_64-linux |
| `wayland-clipboard` | `wl-clipboard-wayland` | `wl-clipboard` | 2.3.0 | x86_64-linux |
| `river` | `wlr-randr-latest` | `wlr-randr` | 0.5.0 | x86_64-linux |
| `river` | `wlroots-latest` | `wlroots` | 0.20.2 | x86_64-linux |
| `wordcraft` | `wordcraft` | `wordcraft` | 0.21.0 | x86_64-linux |
| `wayland-clipboard` | `xdg-utils/wayland` | `xdg-utils-wayland` | 1.2.1 | x86_64-linux |
| `xlibre` | `xf86-input-keyboard-xlibre` | `xf86-input-keyboard-xlibre` | 25.0.0 | x86_64-linux |
| `xlibre` | `xf86-input-mouse-xlibre` | `xf86-input-mouse-xlibre` | 25.0.0 | x86_64-linux |
| `xlibre` | `xf86-input-wacom-xlibre` | `xf86-input-wacom-xlibre` | 1.2.4 | x86_64-linux |
| `xlibre` | `xf86-video-ark-xlibre` | `xf86-video-ark-xlibre` | 25.0.0 | x86_64-linux |
| `xlibre` | `xf86-video-i128-xlibre` | `xf86-video-i128-xlibre` | 25.0.0 | x86_64-linux |
| `xlibre` | `xf86-video-qxl-xlibre` | `xf86-video-qxl-xlibre` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-input-elographics` | `xlibre-input-elographics` | 25.0.1 | x86_64-linux |
| `xlibre` | `xlibre-input-evdev` | `xlibre-input-evdev` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-input-joystick` | `xlibre-input-joystick` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-input-keyboard` | `xlibre-input-keyboard` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-input-libinput` | `xlibre-input-libinput` | 25.0.1 | x86_64-linux |
| `xlibre` | `xlibre-input-mouse` | `xlibre-input-mouse` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-input-synaptics` | `xlibre-input-synaptics` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-input-vmmouse` | `xlibre-input-vmmouse` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-input-void` | `xlibre-input-void` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-input-wacom` | `xlibre-input-wacom` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-server` | `xlibre-server` | 25.2.4 | x86_64-linux |
| `xlibre` | `xlibre-video-amdgpu` | `xlibre-video-amdgpu` | 25.1.2 | x86_64-linux |
| `xlibre` | `xlibre-video-apm` | `xlibre-video-apm` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-ark` | `xlibre-video-ark` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-ast` | `xlibre-video-ast` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-ati` | `xlibre-video-ati` | 25.0.1 | x86_64-linux |
| `xlibre` | `xlibre-video-chips` | `xlibre-video-chips` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-cirrus` | `xlibre-video-cirrus` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-dummy` | `xlibre-video-dummy` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-fbdev` | `xlibre-video-fbdev` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-freedreno` | `xlibre-video-freedreno` | 25.0.0 | Other target |
| `xlibre` | `xlibre-video-geode` | `xlibre-video-geode` | 25.0.0 | Other target |
| `xlibre` | `xlibre-video-i128` | `xlibre-video-i128` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-i740` | `xlibre-video-i740` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-intel` | `xlibre-video-intel` | 25.0.2 | x86_64-linux |
| `xlibre` | `xlibre-video-mach64` | `xlibre-video-mach64` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-mga` | `xlibre-video-mga` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-neomagic` | `xlibre-video-neomagic` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-nested` | `xlibre-video-nested` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-nouveau` | `xlibre-video-nouveau` | 25.0.1 | x86_64-linux |
| `xlibre` | `xlibre-video-nv` | `xlibre-video-nv` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-ps3` | `xlibre-video-ps3` | 1.2.6.1 | Other target |
| `xlibre` | `xlibre-video-qxl` | `xlibre-video-qxl` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-r128` | `xlibre-video-r128` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-rendition` | `xlibre-video-rendition` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-s3virge` | `xlibre-video-s3virge` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-savage` | `xlibre-video-savage` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-siliconmotion` | `xlibre-video-siliconmotion` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-sis` | `xlibre-video-sis` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-sisusb` | `xlibre-video-sisusb` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-tdfx` | `xlibre-video-tdfx` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-trident` | `xlibre-video-trident` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-v4l` | `xlibre-video-v4l` | 25.0.1 | x86_64-linux |
| `xlibre` | `xlibre-video-vbox` | `xlibre-video-vbox` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-vesa` | `xlibre-video-vesa` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-vmware` | `xlibre-video-vmware` | 25.0.0 | x86_64-linux |
| `xlibre` | `xlibre-video-voodoo` | `xlibre-video-voodoo` | 25.0.0 | x86_64-linux |
| `xmonad-wayland` | `xmonad-wayland` | `xmonad-wayland` | 0.5.0 | x86_64-linux |
| `xmonad` | `xmonad` | `xmonad` | 0.18.1 | x86_64-linux |
| `river` | `xwayland-latest` | `xorg-server-xwayland` | 24.1.14 | x86_64-linux |
| `einvoicing` | `xrechnung-validator-configuration` | `xrechnung-validator-configuration` | 2026-08-31 | x86_64-linux |
| `video` | `yt-dlp` | `yt-dlp` | 2026.12.12 | x86_64-linux |
| `video` | `ytfzf` | `ytfzf` | 2.6.2 | x86_64-linux |
| `zabbix` | `zabbix-agent2` | `zabbix-agent2` | 8.0.0 | x86_64-linux |
| `zabbix` | `zabbix-agentd` | `zabbix-agentd` | 8.0.0 | x86_64-linux |
| `zabbix` | `zabbix-get` | `zabbix-get` | 8.0.0 | x86_64-linux |
| `zabbix` | `zabbix-java-gateway` | `zabbix-java-gateway` | 8.0.0 | x86_64-linux |
| `zabbix` | `zabbix-js` | `zabbix-js` | 8.0.0 | x86_64-linux |
| `zabbix` | `zabbix-proxy` | `zabbix-proxy` | 8.0.0 | x86_64-linux |
| `zabbix` | `zabbix-sender` | `zabbix-sender` | 8.0.0 | x86_64-linux |
| `zabbix` | `zabbix-server` | `zabbix-server` | 8.0.0 | x86_64-linux |
| `zabbix` | `zabbix-web-service` | `zabbix-web-service` | 8.0.0 | x86_64-linux |
| `tailscale` | `tailscale` | `tailscale` | 1.106.4 | x86_64-linux |
| `zaproxy` | `zaproxy` | `zaproxy` | 2.17.1 | x86_64-linux |
| `zen` | `zen-browser-bin` | `zen-browser-bin` | 1.23.4b | x86_64-linux |
| `applications` | `zupt-gui` | `zupt-gui` | 5.2.11 | x86_64-linux |
| `applications` | `zupt` | `zupt` | 5.2.11 | x86_64-linux |

<!-- package-catalog:end -->

## Minimal external-channel dependencies

The workstation can select the channel's own Wayland clipboard recipe through
`(securityops packages wayland-clipboard)` and the Mullvad service through
`(securityops services mullvad)`. The latter defaults to the channel's
`mullvad-vpn-desktop` package and preserves the early-boot firewall service.
The clipboard remains the upstream 2.3.0 package with the same Wayland-specific
XDG dependency rewrite. This does not import the rest of GNU/Radix or
Small Guix. The GNU Guix and Nonguix channels remain required; migration
of a running system requires separate configuration and validation.

### Security Ops Typeface

Install with `guix install font-securityops` (0.2.2). Includes eight verified TTFs: Display, Text and compact Mono (450-unit cell). The typeface is Copyright © 2026 Security Ops® — All rights reserved; official channel and build-farm distribution is authorized by the rights holder. Editable sources remain private.



## Documentation

The [build farm](https://farm.securityops.co/) targets `x86_64-linux`.
Freedreno (ARM), Geode (i686) and PS3 (PowerPC) drivers remain in the complete
inventory but require compatible builders and validation.
Scheduled jobs and private builds are not proof of public substitute availability.

| Guide | Contents |
|---|---|
| [Package modules](#applications) | Project names and Guix module mapping |
| [WhatsAppel](docs/usage.md#whatsappel-emacs-workspace-and-guile-bridge) | Emacs workspace, Guile bridge and separately configured backend |
| [Electronics](docs/usage.md#electronics) | ngspice simulation and Arduino IDE toolchains |
| [Remote desktop](docs/usage.md#remote-desktop) | RustDesk client and self-hosted rendezvous/relay servers |
| [Monitoring](docs/usage.md#monitoring) | Zabbix server, collectors, frontend, JMX and PDF reports |
| [Wazuh](docs/usage.md#wazuh) | Endpoint, manager, indexer, dashboard, alert forwarding and explicit TLS/state setup |
| [XBRL reporting](docs/usage.md#structured-reporting) | Arelle CLI/library, offline validation and graphical-test limits |
| [Identity and official schemas](docs/usage.md#identity-and-official-schema-data) | DigiDoc4, Belgian eID, signature libraries and eSocial formats |
| [AusweisApp](docs/usage.md#ausweisapp-desktop-and-local-sdk) | German eID desktop and local SDK, with matched Qt libraries |
| [OpenPACE](docs/usage.md#openpace-native-eac-library) | Native EAC library, CVC tools and explicitly selected trust |
| [ICP-Brasil data](docs/usage.md#icp-brasil-root-data) | Explicit-purpose roots, original CA collection, Ed521 limits and no automatic trust |
| [XML validation and electronic invoicing](docs/usage.md#xml-validation-with-phive) | PHIVE Java libraries, KoSIT Validator and pinned offline XRechnung rules |
| [Lacuna Web PKI](docs/webpki.md) | Native host, browser manifests and Guix Home setup |
| [AutoFirma](docs/usage.md#autofirma) | Official Linux package, signing commands and browser-integration limits |
| [Usage reference](docs/usage.md) | Services, Guix System and Guix Home examples |
| [Channel authentication](#authentication) | Signing key and channel introduction |
| [Changelog](CHANGELOG.md) | Historical release notes |
| [Licensing](LICENSING.md) | Package and project licensing boundaries |

## Install the channel

Add this entry to your `channels.scm` list. Keep the dependencies available;
`.guix-channel` declares nonguix. A separate XLibre channel is not needed.

```scheme
(channel
 (name 'securityops)
 (url "https://git.securityops.com.br/cristiancmoises/securityops-channel")
 (branch "main")
 (introduction
  (make-channel-introduction
   "1662809a25bf267088b0c066eed8992bd52da8d7"
   (openpgp-fingerprint
    "0CFA 43B9 AA96 42EA AF2B  E983 C4C6 61C9 ECFB 46E8"))))
```

Then update your channels and install the packages you need:

```sh
guix pull
guix install fish kitty zupt zupt-gui
```

For certificate-enabled websites, this channel also provides the
`lacuna-webpki` native host. The [Web PKI guide](docs/webpki.md) covers the
separate browser extension and native messaging setup.

AutoFirma 1.9 is available through `(securityops packages autofirma)`. It is
optional: adding this channel does not install it or change certificate stores.
See the [AutoFirma usage notes](docs/usage.md#autofirma) before browser setup.

A package installed in the user profile does not automatically replace one in
Guix Home or the system profile. Reconfigure the profile that owns the package.
Adding a `(commit "...")` field pins the channel to a reproducible revision.

### ZUPT 5.2.11

`zupt` provides the Rust CLI and bilingual documentation. `zupt-gui` provides
the Rust/Qt Quick desktop interface and uses the matching CLI from the store.
Native hybrid encryption with newly generated keys uses ML-KEM-1024 + X25519;
older ML-KEM-768 backups remain readable. New encrypted archives use format
1.7 and need the 5.2.11 reader or later. The separate `libvuptsdk` is not
part of these package builds.

```sh
guix install zupt zupt-gui
zupt --version
zupt-gui --version
zupt-gui
```

See the upstream [installation guide](https://github.com/cristiancmoises/zupt/blob/v5.2.11/INSTALL.md)
and [GUI guide](https://github.com/cristiancmoises/zupt/blob/v5.2.11/gui/README.md)
for commands, dependencies and restore workflows.

## Prebuilt packages

The public substitute cache is available at
[substitutes.securityops.co](https://substitutes.securityops.co/nix-cache-info),
with [substitutes.securityops.com.br](https://substitutes.securityops.com.br/nix-cache-info)
as an alternative address. Published outputs include Esquema 0.3.0, Wayland
protocols 1.49, eSocial event schemas 1.3-20260701 and communication schemas 1.6.
Other packages remain subject to build and redistribution checks; a successful
build shown on the [farm](https://farm.securityops.co/) does not mean it has
already been published.

Selected package versions in this channel revision are listed below.
The farm reports current build and public substitute status.

| Recipe | Version |
|---|---|
| PipeWire | 1.6.12 |
| Arelle | 2.48.1 |
| sdb | 2.6.4 |
| Tor | 0.4.9.18 |
| Tor Browser | 16.0.4 |
| [ZAP (Zed Attack Proxy)](https://www.zaproxy.org/) (`zaproxy`) | 2.17.1 |
| [Tailscale](https://tailscale.com/) (`tailscale`) | 1.106.4 |
| yt-dlp | 2026.12.12 |
| OpenShot | 4.3.0 |
| libopenshot | 1.3.0 |
| libopenshot-audio | 1.2.0 |
| Kitty | 0.51.1 |
| XLibre Server | 25.2.4 |
| Google Chrome | 159.0.8154.112-1 |
| Ungoogled Chromium | 159.0.8154.112-1 |
| Zabbix | 8.0.0 |
| AusweisApp | 2.6.1 |
| MoneyPrinterTurbo | 1.3.10 |
| Wazuh agent/manager | 4.14.10 |

Google Chrome remains subject to its vendor license and is not published as a
public substitute.

[Corresponding source](https://farm.securityops.co/sources/) provides source
downloads, exact build scripts, patches and license notices for published outputs.

Download and verify the substitute signing key before authorizing it:

```sh
curl --fail --location --output securityops-substitutes.pub \
  https://substitutes.securityops.co/signing-key.pub
echo '5db8721d97525215c3497e999c537ee8aaca56f9ee0f4b03e7ad1f0d028040f8  securityops-substitutes.pub' \
  | sha256sum --check && sudo guix archive --authorize < securityops-substitutes.pub
```

After adding the channel, request a prebuilt output without permitting local
compilation or offloading:

```sh
guix build -e '(@ (securityops packages river) wayland-protocols-latest)' \
  --substitute-urls='https://substitutes.securityops.co https://bordeaux.guix.gnu.org https://ci.guix.gnu.org' \
  --max-jobs=0 --no-offload
```

Substitutes match exact store paths, so channel/dependency revisions and system
architecture must match the available build. This command fails if the required
substitutes are missing. The cache key is separate from the channel's OpenPGP
commit-signing key. Package licenses and notices remain included in the outputs.

## Applications

Application recipes live in modules named for their projects, such as
`(securityops packages zupt)` and `(securityops packages turborec)`. Each recipe
can refresh its own source, version and dependencies. Existing manifests can
keep importing `(securityops packages applications)` or `(securityops packages apps)`:
both re-export the same package bindings. `(securityops packages containers)`
also preserves its Esquema export. Package names and versions are unchanged;
Evelin's Guix package name is `evelin-bin`.

After publishing a channel revision, refresh the owned
[Toys instance](https://toys.securityops.co) and check its indexed commit and
package module/file metadata. Each instance has its own refresh cycle;
[toys.whereis.social](https://toys.whereis.social) is operated externally and
cannot be promised an immediate update.

| Guix package | Recipe module |
|---|---|
| `evelin-bin` | `(securityops packages evelin)` |
| `btp` | `(securityops packages btp)` |
| `mirim` | `(securityops packages mirim)` |
| `torando` | `(securityops packages torando)` |
| `tailscale` | `(securityops packages tailscale)` |
| `zaproxy` | `(securityops packages zaproxy)` |
| `torando-gui` | `(securityops packages torando-gui)` |
| `zupt`, `zupt-gui` | `(securityops packages zupt)` |
| `turborec`, `turborec-nvidia-new-feature` | `(securityops packages turborec)` |
| `guix-install` | `(securityops packages guix-install)` |
| `guixvis` | `(securityops packages guixvis)` |
| `matlivre` | `(securityops packages matlivre)` |
| `emacs-matlibre` | `(securityops packages matlivre)` |
| `moneyprinterturbo` | `(securityops packages moneyprinterturbo)` |
| `esquema` | `(securityops packages esquema)` |
| `whatsappel` | `(securityops packages whatsappel)` |
| `xmonad-wayland` | `(securityops packages xmonad-wayland)` |
| `zen-browser-bin` | `(securityops packages zen)` |

### Zen Browser

`zen-browser-bin` packages the [official Zen 1.23.4b Linux release](https://github.com/zen-browser/desktop/releases/tag/1.23.4b)
for `x86_64-linux`, with a pinned SHA-256. Install with
`guix install zen-browser-bin` and launch `zen-browser` or `zen`.
Updates are managed through Guix. This adapts the upstream binary;
it does not compile Firefox from source. The sandbox and bundled notices
are preserved. Building a package does not automatically publish substitutes.

### WhatsAppel

WhatsAppel 3.3.1 is available as `whatsappel`, through
`(securityops packages whatsappel)` and the application collection:

```sh
guix install whatsappel
whatsappel --help
```

The package includes the Emacs client, Python workers and `whatsappel-bridge`.
It uses your selected Emacs and existing configuration; installation does not
start a service or pair an account. Configure wuzapi separately. The optional
Rust `pqenv` helper and external mpv playback are not bundled. See the
[usage and validation limits](docs/usage.md#whatsappel-emacs-workspace-and-guile-bridge).

### TurboRec

TurboRec 3.10.4 is available through `(securityops packages turborec)`:

```sh
guix package -e '(@ (securityops packages turborec) turborec)'
turborec gui
```

It includes English and Brazilian Portuguese documentation under
`share/doc/turborec`. Auto can fall back to CPU; explicitly selecting a GPU
requires a compatible driver and an FFmpeg build with that encoder.
Manual Chroma is off by default (compatible automatic 4:2:0); English,
Best/Auto/23 fps/4K remain the main application's defaults.
Completed files are checked for streams, positive duration and initial frames
before confirming Saved; this bounded check is not a whole-file scan. The
legacy launcher also preserves argument boundaries on Bash 3.2.

For NVIDIA/wlroots Wayland, the explicit `turborec-nvidia-new-feature` variant
uses a matched NVENC-capable wf-recorder 0.6.0/FFmpeg 8.1.3 pair. The rest of
its pipeline uses FFmpeg 9.0.2. Installing a different terminal FFmpeg cannot
replace the recorder's libavcodec dependency; FFmpeg 9 is not ABI-compatible
with this wf-recorder build. After updating the channel, choose one command:

```sh
# First installation, when neither app variant is installed in this profile
guix package -e '(@ (securityops packages turborec) turborec-nvidia-new-feature)'
# OR replace an already installed generic turborec in the same transaction
guix package -r turborec -e '(@ (securityops packages turborec) turborec-nvidia-new-feature)'
```

Do not install both app variants in one profile: they provide the same commands.
The generic app remains free of proprietary NVIDIA dependencies. The variant
does not change or activate a kernel driver, globally override library paths,
or reboot. GPU encoding uses CPU-resident capture/conversion frames, not a
zero-copy CUDA pipeline; its full-profile check is not device certification.
Recipe checks: `guix repl -L . tests/wf-recorder-packages.scm` and
`guix repl -L . tests/turborec-backend-packages.scm`.

### FFmpeg and NVIDIA encoding

`(securityops packages video)` provides FFmpeg 9.0.2 and NVENC headers
13.1.15.0. For a first installation, choose the CPU/general-purpose build
without NVIDIA dependencies:

```sh
guix package -e '(@ (securityops packages video) ffmpeg)'
```

For NVIDIA's new-feature driver, choose the explicit NVENC/NVDEC variant.
If `ffmpeg` is already installed in the same user profile, replace it in one
transaction:

```sh
guix package -r ffmpeg -e '(@ (securityops packages video) ffmpeg-nvidia-new-feature)'
```

If neither variant is installed in that profile, omit the removal:

```sh
guix package -e '(@ (securityops packages video) ffmpeg-nvidia-new-feature)'
```

To switch an installed NVIDIA variant back to CPU/general-purpose:

```sh
guix package -r ffmpeg-nvidia-new-feature -e '(@ (securityops packages video) ffmpeg)'
```

Do not keep both variants in one profile: their executable and library files
collide. Removal requires the named package to be installed. Packages in
other profiles are unchanged. Check `ffmpeg -version` and
`ffmpeg -hide_banner -encoders` after choosing the appropriate command.

For software H.266/VVC decoding, this module also provides `vvdec` 3.2.1 and
`ffmpeg-vvdec` (FFmpeg 9.0.2 with the external, hash-pinned VVdeC integration
patch). Install `ffmpeg-vvdec` in a separate profile: it provides the same
`ffmpeg` executable and libraries as the other variants, so one profile cannot
contain both. Select `libvvdec` with `-c:v libvvdec`; the package build checks
decoding against an official 30-frame conformance stream.

SDK 13.1 requires driver 610 or newer. The CUDA, NVENC and NVCUVID userspace
libraries embedded in this build must also match the running kernel driver.
This package does not install or activate a kernel module. Listing an encoder
does not prove that hardware encoding works; test an actual encode before
using it for recording. If Guix Home owns your `ffmpeg`, select this variant
in `home.scm` and reconfigure that profile; check `command -v ffmpeg` to
confirm which executable wins. Already-built applications may retain their
own FFmpeg dependency: changing the terminal command does not replace it.

An actual short encoding check, without capturing your screen or microphone:

```sh
ffmpeg -hide_banner -nostdin -f lavfi -i testsrc2=size=1280x720:rate=23 \
  -frames:v 23 -an -c:v h264_nvenc -preset p6 -f null -
```

Validated on x86_64-linux with an RTX 4060 and driver 615.71.09: both native
builds passed 2,895 FATE tests each, including all three Frei0r tests. Short
synthetic H.264, HEVC and AV1 videos passed NVENC encoding, NVDEC decoding,
4K/23 fps, YUV420 and BT.709 metadata checks in MP4/MKV/WebM. CPU H.264/AAC
recording and complete decoding also passed. This does not establish support
for every GPU, other architectures, or an application's separate capture
backend; those need their own tests.

Recipe regression checks: `guix repl -L . tests/ffmpeg-packages.scm`.

River 0.4 and its desktop helpers are available through
`(securityops packages river)`. The [separate-profile example](docs/usage.md#consuming-the-channel-from-etcconfigscm-and-homescm)
also includes the updated audio packages. River 0.4 needs an external window
manager; this channel ships the XMonad Wayland manager through
`(securityops packages xmonad-wayland)`, built from the signed commit of its
public repository, and a physical River desktop running it has been in use
since September 2026. The latest upstream XMonad core and contrib releases
are available through `(securityops packages xmonad)`. The manager also
accepts the classic `xmonad.hs` idiom via `xmonad-wayland --recompile`,
which makes migrating an X11 configuration to River straightforward.

## Repositories

All repositories use the same channel introduction.

| Role | Repository |
|---|---|
| Canonical | [git.securityops.com.br](https://git.securityops.com.br/cristiancmoises/securityops-channel) |
| Mirror | [Codeberg](https://codeberg.org/berkeley/securityops-channel) |
| Mirror (authenticated branch) | [GitHub](https://github.com/cristiancmoises/securityops-channel), `packages/matlivre-authenticated` |

`git.securityops.co` serves the same Forgejo instance as the canonical address.
Publish Forgejo changes through `git.securityops.com.br`.

For Guix signature authentication on GitHub, configure branch
`packages/matlivre-authenticated`; GitHub’s default `main` contains unsigned
commits and does not authenticate under the introduction above.

## Build and check a local checkout

With nonguix available to your Guix:

```sh
guix repl -L . etc/package-inventory.scm.in
guix build -L . fish
./update-channel check
```

The update helper checks its registered packages, not the entire channel.
Unconfirmed upstream results are reported as incomplete and return a nonzero
status. Hydra, proxychains-ng and Torando are checked for deliberate source
updates.
Fish requires matching Cargo inputs; Emacs requires version-specific patches.
Glances checks stable numeric tags including packaging hotfixes. OpenShot is
checked separately because its matching libopenshot and libopenshot-audio
versions must be qualified together; it is not an auto-refresh target.
Binary packages and vendored applications need deliberate source/hash updates.
The Mullvad check requires a desktop release with a Linux AMD64 package.
Ungoogled Chromium follows the Portable Linux release.

LibreWolf checks stable source releases on the project's Forgejo. If the
release API is unavailable, it checks the current Codeberg tags.
Drafts and prereleases are excluded. An unavailable result is reported
as unknown.

## Authentication

The introduction pins commit `1662809a25bf267088b0c066eed8992bd52da8d7`
and key `0CFA 43B9 AA96 42EA AF2B E983 C4C6 61C9 ECFB 46E8`.
The public key is on the `keyring` branch; authorized signers are recorded in
`.guix-authorizations`.

On 2026-10-23, internal documentation was removed from the repository history.
The signing key is unchanged, but commit IDs and the introduction changed.
Update existing channel declarations to the introduction above. Replace old
`(commit "...")` pins with a revision from the new history, or remove the pin to
follow the configured branch. On GitHub, use
`packages/matlivre-authenticated`, not the default `main`. Older profile
generations may reject the rewritten ancestry; validate the new channel in a
fresh Guix profile before migrating. Keep signature verification enabled.

```sh
guix git authenticate 1662809a25bf267088b0c066eed8992bd52da8d7 \
  "0CFA 43B9 AA96 42EA AF2B E983 C4C6 61C9 ECFB 46E8"
```

## License

Channel code is GPL-3.0-or-later; see [LICENSE](LICENSE).
Packaged programs retain their own licenses. See [LICENSING.md](LICENSING.md).

### MatLivre / MatLibre (Emacs)

`matlivre` 0.2.1 and `emacs-matlibre` provide scientific computing in the
desktop app and graphical/terminal Emacs. See [installation, Emacs commands
and binary build-farm requirements](docs/matlivre.md).

See [Torando on Guix](docs/torando.md) for CLI routing, GUI service updates
and the CA-bundle correction in `torando-gui` 1.4.2.
