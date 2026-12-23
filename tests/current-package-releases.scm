;;; SPDX-License-Identifier: GPL-3.0-or-later
;;; Run: guix repl -L . tests/current-package-releases.scm
(define-module (tests current-package-releases))
(use-modules (guix packages)
             (guix base32)
             (guix gexp)
             (guix utils)
             (srfi srfi-64)
             ((securityops packages audio) #:prefix audio:)
             ((securityops packages browsers) #:prefix browsers:)
             ((securityops packages chromium) #:prefix chromium:)
             ((securityops packages reporting) #:prefix reporting:)
             ((securityops packages river) #:prefix river:)
             ((securityops packages security) #:prefix security:)
             ((securityops packages tor) #:prefix tor:)
             ((securityops packages video) #:prefix video:)
             ((securityops packages zabbix) #:prefix zabbix:)
             ((xlibre) #:prefix xlibre:))

(define (contains-value? tree value)
  (cond ((equal? tree value) #t)
        ((pair? tree) (or (contains-value? (car tree) value)
                          (contains-value? (cdr tree) value)))
        (else #f)))

(define (run-tests)
  (test-begin "current-package-releases")
  (test-equal "PipeWire stable" "1.6.12"
    (package-version audio:pipewire-latest))
  (test-equal "Arelle stable" "2.48.1"
    (package-version reporting:arelle))
  (test-equal "Chrome stable" "159.0.8154.112-1"
    (package-version browsers:google-chrome-stable))
  (test-equal "portable Chromium stable" "159.0.8154.112-1"
    (package-version chromium:ungoogled-chromium-bin))
  (test-equal "Xwayland stable, not a release candidate" "24.1.14"
    (package-version river:xwayland-latest))
  (test-equal "Hydra stable package version" "9.9"
    (package-version security:hydra))
  (test-equal "sdb stable" "2.6.4"
    (package-version security:sdb))
  (test-equal "Tor stable" "0.4.9.18"
    (package-version tor:tor))
  (test-equal "Tor Browser stable" "16.0.4"
    (package-version tor:torbrowser))
  ;; The pinned source contains ICU 78.3. Guix may use the bundled ICU
  ;; when Mozilla patches are needed, rather than --with-system-icu.
  (let ((source (package-source tor:torbrowser)))
    (test-equal "Tor Browser pins the source with bundled ICU 78.3"
      (string-append
       "https://archive.torproject.org/tor-package-archive/torbrowser/"
       "16.0.4/src-firefox-tor-browser-153.9.0esr-16.0-1-build2.tar.xz")
      (origin-uri source))
    (test-equal "Tor Browser source digest pins bundled ICU 78.3"
      "00imdyb1kc7hrd7ahk85rwvpv6wjf6zlip6sdsaw9ajbcsargpy4"
      (bytevector->nix-base32-string (content-hash-value (origin-hash source))))
    (let* ((icu (lookup-package-input tor:torbrowser "icu4c"))
           (flags (apply (lambda* (#:key configure-flags #:allow-other-keys)
                           configure-flags)
                         (package-arguments tor:torbrowser)))
           (system-icu? (contains-value? (gexp->approximate-sexp flags)
                                         "--with-system-icu")))
      (test-assert "Tor Browser ICU mode matches its dependency"
        (if system-icu?
            (and icu (version>=? (package-version icu) "78.1"))
            (not icu)))))
  (test-equal "Tor Browser assets match" "16.0.4"
    (package-version tor:torbrowser-assets))
  (test-equal "yt-dlp stable" "2026.12.12"
    (package-version video:yt-dlp))
  (test-equal "OpenShot stable" "4.3.0"
    (package-version video:openshot))
  (test-equal "libopenshot stable" "1.3.0"
    (package-version video:libopenshot))
  (test-equal "libopenshot-audio stable" "1.2.0"
    (package-version video:libopenshot-audio))
  (test-equal "OpenShot uses the matching library" "1.3.0"
    (package-version (lookup-package-input video:openshot "libopenshot")))
  (test-equal "libopenshot uses CPU FFmpeg 9.0.2" "9.0.2"
    (package-version (lookup-package-propagated-input video:libopenshot "ffmpeg")))
  (let ((renderer (lookup-package-propagated-input video:mpv "libplacebo")))
    (test-assert "mpv renderer satisfies its upstream minimum"
      (version>=? (package-version renderer) "7.387.0"))
    (test-assert "renderer declares its native Jinja generator"
      (member "python-jinja2"
              (map (lambda (input) (package-name (cadr input)))
                   (package-native-inputs renderer)))))
  (test-equal "XLibre stable" "25.2.4"
    (package-version xlibre:xlibre-server))
  (test-equal "Zabbix stable" "8.0.0"
    (package-version zabbix:zabbix-agentd))
  (let ((runner (test-runner-current)))
    (test-end "current-package-releases")
    (exit (if (zero? (test-runner-fail-count runner)) 0 1))))

(when (string=? (basename (car (command-line))) "current-package-releases.scm")
  (run-tests))
