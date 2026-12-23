;;; SPDX-License-Identifier: GPL-3.0-or-later
;;; Copyright © 2026 Cristian Cezar Moisés <ethicalhacker@riseup.net>
;;;
;;; This file is part of the securityops channel.
;;;
;;; Curated security / pentest toolset.  These are tools that Guix already ships
;;; at a current version, re-exported here so the channel is a single place to
;;; pull the securityops toolkit (they transparently track Guix).  Tools NOT yet
;;; in Guix (sqlmap, ffuf, gobuster, rustscan, mitmproxy, sleuthkit, volatility3,
;;; …) are tracked as TODO in README.md and added as they are packaged.

(define-module (securityops packages security)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix git-download)
  #:use-module (guix gexp)
  #:use-module (guix utils)
  #:use-module ((gnu packages admin) #:prefix adm:)
  #:use-module ((gnu packages bash) #:prefix bash:)
  #:use-module ((gnu packages crypto) #:prefix crypto:)
  #:use-module ((gnu packages databases) #:prefix db:)
  #:use-module ((gnu packages networking) #:prefix net:)
  #:use-module ((gnu packages password-utils) #:prefix pw:)
  #:use-module ((gnu packages engineering) #:prefix eng:)
  #:use-module ((gnu packages firmware) #:prefix fw:)
  #:use-module ((gnu packages golang-crypto) #:prefix gc:))

;;; Recon / network mapping.  nmap/fping/mtr are bumped ahead of Guix (Guix lags
;;; upstream); inherit Guix's package and override only version + source hash.
(define-public nmap
  (package
    (inherit adm:nmap)
    (version "7.993")
    (source
     (origin
       (method url-fetch)
       (uri (string-append "https://nmap.org/dist/nmap-" version ".tar.bz2"))
       (sha256
        (base32 "0ncwqzhp2xf0y6j20i89ijj8dfn5sicvkzmqbp5wxgqm97q5a3i7"))))
    (arguments
     ;; 7.993 ships ndiff/ndifftest.py already ported to importlib, so
     ;; Guix's inherited python-3.12 fix would match inside the new
     ;; "import importlib.util" line and corrupt it.
     (substitute-keyword-arguments (package-arguments adm:nmap)
       ((#:phases phases)
        #~(modify-phases #$phases
            (delete 'fix-tests-for-python-3.12)))))))
(define-public masscan adm:masscan)
(define-public arp-scan net:arp-scan)
(define-public netdiscover net:netdiscover)
(define-public fping
  (package
    (inherit net:fping)
    (version "5.6")                     ;Guix lags at 5.3
    (source
     (origin
       (method url-fetch)
       (uri (string-append "https://fping.org/dist/fping-" version ".tar.gz"))
       (sha256
        (base32 "14sx0c026dmjcm7xz9f7c0j3vj0qi2hmp61x723z5s2wmphianpv"))))))
;; mtr — the official 0.96 release is a clean version/source bump over Guix's
;; 0.95 recipe.  Both packet/utils.h and ui/utils.h are present in the release;
;; no downstream include-path patch is required.
(define-public mtr
  (package
    (inherit net:mtr)
    (version "0.96")
    (source
     (origin
       (method url-fetch)
       (uri (string-append "https://www.bitwizard.nl/mtr/files/mtr-"
                           version ".tar.gz"))
       (sha256
        (base32 "0yh3544x4rhrhcp92s2svznbqf8jknzrznphl8g6qqazingrmlgz"))))))
(define-public whois net:whois)
;; ProxyChains NG 4.18, upstream stable release.
(define-public proxychains-ng
  (package
    (inherit net:proxychains-ng)
    (version "4.18")
    (source
     (origin
       (inherit (package-source net:proxychains-ng))
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/rofl0r/proxychains-ng.git")
             (commit "0d8f57e7d8c007804d6dff085a88d8eff5aad2ca")))
       (file-name (git-file-name "proxychains-ng" version))
       (sha256
        (base32 "16m3znqc7q8zsxrfrgv3nndqm3qfxgvbkxqqgasja1sjxhmcjpyy"))))))

;;; Wireless
(define-public aircrack-ng net:aircrack-ng)
(define-public reaver net:reaver)
(define-public kismet
  (package
    (inherit net:kismet)
    (version "2026.10.R1")
    (source
     (origin
       (inherit (package-source net:kismet))
       (uri (git-reference
             (url "https://www.kismetwireless.net/git/kismet.git")
             (commit "kismet-2026-10-R1")))
       (file-name (git-file-name "kismet" version))
       (patches
        (map (lambda (patch)
               (if (string=? (basename patch) "kismet-unbundle-boost.patch")
                   (local-file "patches/kismet-unbundle-boost-2026.patch")
                   patch))
             (origin-patches (package-source net:kismet))))
       (sha256
        (base32 "0xxasx229jlg3v73zfhdlqi90wqhhcdrcydw8h1ibfa9sylk25mn"))))))

;;; Password / login cracking — THC-Hydra, bumped ahead of Guix (9.6 -> 9.9).
(define-public hydra
  (package
    (inherit pw:hydra)
    (version "9.9")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/vanhauser-thc/thc-hydra")
             (commit "bcd14dc4b3e0798a52227468a1b4a646475f891a")))
       (file-name (git-file-name "hydra" version))
       (sha256
        (base32 "1gab1v69ch9j1gq35mqzxjd1fclybpw6j54s2w22vn2r00j8cfgz"))))))

;;; Reverse engineering / firmware / forensics.
;; radare2 needs the system-Zydis option and a current sdb.  Guix has
;; Zydis/Zycore, but its older sdb lacks sdb_rename; package current sdb
;; and keep Guix's patches that force offline system sdb/QuickJS builds.
(define-public sdb
  (package
    (inherit db:sdb)
    (version "2.6.4")
    (source
     (origin
       (inherit (package-source db:sdb))
       (uri (git-reference
             (url "https://github.com/radareorg/sdb")
             (commit version)))
       (file-name (git-file-name "sdb" version))
       (sha256
        (base32 "1clifj0k00w95529szfbjhra7j7pnmlgyrgrbxjz208r521z1n6b"))))
    (arguments
     (substitute-keyword-arguments (package-arguments db:sdb)
       ;; sdb 2.6.x builds a shared libsdb and links the sdb binary against
       ;; it.  The default meson layout installs the executable without a
       ;; surviving RUNPATH, so the binary could not find libsdb at runtime.
       ;; Link the executable against the static library instead so it stays
       ;; self-contained.
       ((#:configure-flags flags #~'())
        #~(append #$flags (list "-Ddefault_library=static")))))))

(define-public radare2
  (package
    (inherit eng:radare2)
    (version "6.2.6")
    (source
     (origin
       (inherit (package-source eng:radare2))
       (uri (git-reference
             (url "https://github.com/radareorg/radare2")
             (commit version)))
       (file-name (git-file-name "radare2" version))
       (patches
        (map (lambda (patch)
               (if (string=? (basename patch)
                             "radare2-fix-meson-build-to-use-sys-sdb.patch")
                   (local-file "patches/radare2-system-sdb-6.2.6.patch")
                   patch))
             (origin-patches (package-source eng:radare2))))
       (sha256
        (base32 "1gfkari95nj6xzwfyjd09lmcm5gzfspzrif8fvhmmd0b46x5c1rh"))))
    (arguments
     (substitute-keyword-arguments (package-arguments eng:radare2)
       ((#:configure-flags flags #~'())
        #~(append #$flags
                  (list "-Duse_sys_zydis=true"
                        ;; Meson 1.9 defaults to lib64 on x86_64, but Guix's
                        ;; meson-build-system links against <out>/lib; pin the
                        ;; install directory so r2 and its utilities resolve
                        ;; libr_*.so at runtime.
                        "-Dlibdir=lib")))
       ((#:phases phases)
        #~(modify-phases #$phases
            (add-after 'unpack 'prepare-shell-and-filesystem-tests
              (lambda* (#:key inputs #:allow-other-keys)
                (let ((shell (search-input-file inputs "/bin/sh")))
                  (setenv "SHELL" shell)
                  (substitute* '("test/unit/test_r2r.c"
                                 "libr/include/r_util/r_file.h")
                    (("\"/bin/sh\"") (format #f "~s" shell))))
                (mkdir-p "test/bins/fs")
                (copy-file (assoc-ref inputs "radare2-ext2-fixture")
                           "test/bins/fs/ext2.img")
                (copy-file (assoc-ref inputs "radare2-ntfs-fixture")
                           "test/bins/fs/ntfs.img")))
            (add-after 'unpack 'initialize-test-calling-convention
              (lambda _
                ;; The new variadic test requires the amd64 convention, whose
                ;; database is not installed yet during an isolated build.
                (substitute* "test/unit/test_anal_function.c"
                  (("r_config_set_b \\(core->config, \"anal.esil\", false\\);")
                   (string-append
                    "r_config_set_b (core->config, \"anal.esil\", false);\n"
                    "r_anal_cc_set (core->anal, \"rax amd64(rdi, rsi, rdx, rcx, r8, r9, stack)\");\n"
                    "r_anal_set_cc_default (core->anal, \"amd64\");")))))
            (add-before 'build 'use-build-tree-sandbox-test-library
              (lambda _
                ;; The sandbox dlopen test runs before installation.  Use the
                ;; real build-tree library, preserving every allow/deny check.
                (substitute* "../source/test/unit/test_util.c"
                  (("R2_LIBDIR")
                   (format #f "~s" (string-append (getcwd) "/libr/util"))))))
            (add-after 'install 'check-installed-tmp-filesystem
              (lambda* (#:key tests? #:allow-other-keys)
                (when tests?
                  (use-modules (ice-9 textual-ports) (srfi srfi-13))
                  (call-with-output-file "radare2-installed-check.log"
                    (lambda (port)
                      (parameterize ((current-output-port port)
                                     (current-error-port port))
                        (invoke (string-append #$output "/bin/r2")
                                "-q" "-e" "scr.color=0" "-c"
                                (string-append
                                 "m /tmp tmp;mw /tmp/fixture guix-tmp-fixture;"
                                 "mc /tmp/fixture;q")
                                "malloc://1"))))
                  (let ((result (call-with-input-file "radare2-installed-check.log"
                                  get-string-all)))
                    (display result)
                    (unless (string=? (string-trim-both result) "guix-tmp-fixture")
                      (error "Installed tmp filesystem round trip failed"))))))))))
    (inputs
     (modify-inputs (package-inputs eng:radare2)
       (replace "sdb" sdb)
       (append eng:zydis eng:zycore bash:bash-minimal)))
    (native-inputs
     (append
      (list
       (list "radare2-ext2-fixture"
             (origin
               (method url-fetch)
               (uri "https://raw.githubusercontent.com/radareorg/radare2-testbins/297b778000bbfaf9bf4717cb95535c3b80d52e3e/fs/ext2.img")
               (sha256
                (base32 "1izzkdgb2g79cnyr8shlysknrm5sx48r7vqa511cyx5hdv6h6hn7"))))
       (list "radare2-ntfs-fixture"
             (origin
               (method url-fetch)
               (uri "https://raw.githubusercontent.com/radareorg/radare2-testbins/297b778000bbfaf9bf4717cb95535c3b80d52e3e/fs/ntfs.img")
               (sha256
                (base32 "1d58dmhc9sm7lhv0i2l2jylgjdn4s7fkh8pvjrf7lfv73a9d3b9v")))))
      (package-native-inputs eng:radare2)))
    ;; Guix exposes sdb to consumers through radare2's propagated inputs, not
    ;; regular inputs.  Keep that public dependency on the channel's current
    ;; package as well, otherwise a profile containing both packages conflicts
    ;; with the inherited 2.4.6 copy.
    (propagated-inputs
     (modify-inputs (package-propagated-inputs eng:radare2)
       (replace "sdb" sdb)))))

;; Rizin 0.9 removed the Swift-demangler option and added a Zydis backend.
;; Use Guix's system libraries except OpenSSL: 0.9.1's system-OpenSSL SHA3
;; plugin is named sha3_224 while the public API/tests require sha3-224.
;; Rizin's bundled hash implementation is offline, passes the complete suite,
;; and returns the expected digest.
(define-public rizin
  (package
    (inherit eng:rizin)
    (version "0.9.1")
    (source
     (origin
       (inherit (package-source eng:rizin))
       (uri (string-append
             "https://github.com/rizinorg/rizin/releases/download/v"
             version "/rizin-src-v" version ".tar.xz"))
       (sha256
        (base32 "1jixajg107lxhdqywvs97s0izz27yyqphm718akxvbx7miywvhbs"))))
    (arguments
     (substitute-keyword-arguments (package-arguments eng:rizin)
       ((#:configure-flags _)
        #~(list "--wrap-mode=nodownload"
                "-Dpackager=guix"
                (string-append "-Dpackager_version=" #$version)
                "-Duse_sys_capstone=enabled"
                "-Duse_sys_magic=enabled"
                "-Duse_sys_zydis=enabled"
                "-Duse_sys_libzip=enabled"
                "-Duse_sys_zlib=enabled"
                "-Duse_sys_lz4=enabled"
                "-Duse_sys_libzstd=enabled"
                "-Duse_sys_blake3=enabled"
                "-Duse_sys_xxhash=enabled"
                "-Duse_sys_openssl=disabled"
                "-Duse_sys_tree_sitter=enabled"
                "-Duse_sys_lzma=enabled"
                "-Duse_sys_libmspack=enabled"
                "-Duse_sys_pcre2=enabled"
                "-Duse_zlib=true"
                "-Duse_lzma=true"
                "-Dinstall_sigdb=false"
                "-Duse_gpl=true"))))
    (inputs
     (modify-inputs (package-inputs eng:rizin)
       (append crypto:blake3 eng:zydis eng:zycore)))))
(define-public binwalk fw:binwalk)

;;; Crypto
(define-public age
  (package
    (inherit gc:age)
    (version "1.4.0")
    (arguments
     (substitute-keyword-arguments (package-arguments gc:age)
       ((#:build-flags _)
        #~(list (string-append "-ldflags=-X main.Version="
                               #$(package-version this-package))))))
    (source
     (origin
       (inherit (package-source gc:age))
       (uri (git-reference
             (url "https://github.com/FiloSottile/age")
             (commit (string-append "v" version))))
       (sha256
        (base32 "1l1al4hxfmc9c1yyjciif1pnxp0m6v4bicyf3nym2njmv16ina4y"))))))

;;; System auditing / hardening — bumped ahead of Guix: 3.1.1 -> 3.1.7 (latest).
;;; Lynis is a pure-shell auditing tool; inherit Guix's package and override only
;;; version + source (git tag, commit = version), keeping Guix's snippet that
;;; strips the proprietary bundled plugins.  Guix's arguments (incl. the check
;;; phase that runs the separate `lynis-sdk' suite, which Guix pins to the 3.1.1
;;; release) are inherited unchanged: that suite RUNS and PASSES against 3.1.7,
;;; so tests are kept.  (A future bump may need the `lynis-sdk' input re-pinned,
;;; as Guix's own comment notes.)
;;; Re-verified on 2026-09-17: 3.1.7 is still the newest upstream release
;;; (GitHub release 2026-06-25; no newer tag), the pinned hash was recomputed
;;; byte-exact with `guix hash -rx' on a fresh tag checkout, and `guix build'
;;; passed with the inherited lynis-sdk test suite.  No recipe change was
;;; needed; the installed-profile state is documented in the refresh report.
;;; Hash: `guix hash -rx' on a checkout of the 3.1.7 tag.
(define-public lynis
  (package
    (inherit adm:lynis)
    (version "3.1.7")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/CISOfy/lynis")
             (commit version)))
       (file-name (git-file-name "lynis" version))
       (sha256
        (base32 "0l51ksc7x6zv7li5wljzrh8q09wnhqkjynpzjshr1p6zvvzg9c5n"))
       (modules '((guix build utils)))
       (snippet
        ;; All bundled plugins are proprietary; drop them.
        '(begin
           (for-each delete-file (find-files "plugins"))))))))
