;;; SPDX-License-Identifier: GPL-3.0-or-later
;;; Copyright © 2026 Cristian Cezar Moisés <ethicalhacker@riseup.net>
;;;
;;; This file is part of the securityops channel.
;;;
;;; Tor and Tor Browser — latest upstream releases, source-built (Guix-pure),
;;; with real downloaded source hashes.

(define-module (securityops packages tor)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix git-download)
  #:use-module (guix gexp)
  #:use-module (guix utils)
  #:use-module (guix build-system copy)
  #:use-module (gnu build icecat-extension)
  #:use-module (gnu packages browser-extensions)
  #:use-module (gnu packages compression)
  #:use-module ((gnu packages icu4c)
                #:prefix icu4c:)
  #:use-module ((gnu packages rust-apps)
                #:prefix rust-apps:)
  #:use-module ((guix licenses)
                #:prefix license:)
  #:use-module ((gnu packages tor)
                #:prefix tor:)
  #:use-module ((gnu packages tor-browsers)
                #:prefix tb:))

;;; ---------------------------------------------------------------------------
;;; tor — stable upstream release, ahead of the base Guix recipe.
;;; Plain GNU build system; inherit everything and swap source only.
;;; Hash: `guix download https://dist.torproject.org/tor-0.4.9.17.tar.gz'.
;;; ---------------------------------------------------------------------------
(define-public tor
  (package
    (inherit tor:tor)
    (version "0.4.9.18")
    (source
     (origin
       (method url-fetch)
       (uri (string-append "https://dist.torproject.org/tor-" version
                           ".tar.gz"))
       (sha256
        (base32 "0nfwdicgvqzvs60nw72b31jjqbsrhrjn1lf9wa1qgpgsp7ij20yl"))))))

;; All browser inputs below follow tbb-16.0.4-build1 of tor-browser-build.
;; Translation commits come from projects/translation/config; Firefox locale
;; data is the revision in the released source's l10n-changesets.json.
(define torbrowser-translation-base
  (origin
    (method git-fetch)
    (uri (git-reference
          (url "https://gitlab.torproject.org/tpo/translation.git")
          (commit "4c39222497665d8cd25524a7339a8ac6e45a6161")))
    (file-name "translation-base-browser")
    (sha256 (base32 "19chq4hrf1d86d07lrx1k3f2ciai6p72gfwlrphjr9rv6q0bvqiz"))))

(define torbrowser-translation-specific
  (origin
    (method git-fetch)
    (uri (git-reference
          (url "https://gitlab.torproject.org/tpo/translation.git")
          (commit "4b4d5ef435e6422d73449364700ae16eafb55041")))
    (file-name "translation-tor-browser")
    (sha256 (base32 "00h96s8g9k44gkd4pqvs8hna1qxbaz1ilivvsf28wafmdn6jsi57"))))

(define torbrowser-firefox-locales
  (let ((commit "7098ff573b1c7bd1983e7fbb8ac33f18717a923f"))
    (package
      (inherit (@@ (gnu packages tor-browsers) firefox-locales))
      (version (git-version "0.0.0" "2" commit))
      (source
       (origin
         (method git-fetch)
         (uri (git-reference
               (url "https://github.com/mozilla-l10n/firefox-l10n")
               (commit commit)))
         (file-name (git-file-name "firefox-locales" version))
         (sha256
          (base32 "16lw6bswspw71a40arf87k9iill19cw9kf9s7gv19zn795nnvcm3")))))))

(define torbrowser-tor-client
  (package
    (inherit tor:tor-client)
    (version "0.4.9.18")
    (source
     (origin
       (method url-fetch)
       (uri (string-append "https://dist.torproject.org/tor-" version ".tar.gz"))
       (sha256
        (base32 "0nfwdicgvqzvs60nw72b31jjqbsrhrjn1lf9wa1qgpgsp7ij20yl"))))))

(define torbrowser-noscript
  (let ((base (@@ (gnu packages browser-extensions) noscript)))
    (make-icecat-extension (package
                             (inherit base)
                             (version "13.6.40.1984")
                             (source
                              (origin
                                (inherit (package-source base))
                                (uri (string-append
                                      "https://archive.torproject.org/tor-package-archive/"
                                      "torbrowser/noscript/noscript-" version
                                      ".xpi"))
                                (sha256
                                 (base32
                                  "0dj1iz7vi8cf856lk1ap3qifsc8gj3lnnqy4793rz9yf37qqid4q"))))
                             ;; Bundled flextabs and he JavaScript libraries use the Expat license.
                             (license (list license:gpl3+ license:expat))))))

(define-public torbrowser-assets
  (package
    (name "torbrowser-assets")
    (version "16.0.4")
    (source
     (origin
       (method url-fetch)
       (uri (string-append
             "https://archive.torproject.org/tor-package-archive/torbrowser/"
             version "/tor-browser-linux-x86_64-" version ".tar.xz"))
       (sha256
        (base32 "0m8q2b53vjdmwgdb9l60s9r4dccx8930d7fxdxg4w9lpnqhjlalc"))))
    (build-system copy-build-system)
    (arguments
     (list
      #:install-plan ''(("Browser" "."
                         #:include-regexp ("^\\./TorBrowser/Tor/torrc-defaults"
                                           "^\\./fonts/"))
                        ("Browser/TorBrowser/Tor/torrc-defaults"
                         "TorBrowser/Data/Tor/torrc-defaults")
                        ("Browser/TorBrowser/Docs/Licenses"
                         "share/doc/torbrowser-assets"
                         #:include ("Noto-CJK-Font.txt" "Noto-Fonts.txt"
                                    "tor.txt"))
                        ("chrome/toolkit/content/global/license.html"
                         "share/doc/torbrowser-assets/Firefox-license.html"))
      #:phases
      #~(modify-phases %standard-phases
          (add-before 'install 'preserve-font-licenses
            (lambda _
              ;; Includes the Twemoji attribution omitted from the
              ;; bundle's standalone license directory.
              (invoke "unzip" "-q" "Browser/omni.ja"
                      "chrome/toolkit/content/global/license.html"))))))
    (native-inputs (list unzip))
    (home-page "https://www.torproject.org")
    (synopsis "Tor Browser assets (fonts and torrc-defaults)")
    (description
     "Fonts and configuration files extracted from the official Tor
Browser bundle, matching the @code{torbrowser} version in this channel.")
    ;; Noto fonts, Twemoji artwork, and Tor's default configuration.
    (license (list license:silofl1.1 license:cc-by4.0 license:bsd-3))))

(define-public torbrowser
  ;; Guix's constructor accepts coherent assets and translations; inheriting
  ;; its public package alone leaves those inputs pinned to an older release.
  ;; Keep the private API use here so a Guix API change fails at evaluation.
  (let* ((upstream ((@@ (gnu packages tor-browsers) make-torbrowser)
                    #:moz-app-name "torbrowser"
                    #:moz-app-remotingname "Tor Browser"
                    #:branding-directory "browser/branding/tb-release"
                    #:translation-base torbrowser-translation-base
                    #:translation-specific torbrowser-translation-specific
                    #:assets torbrowser-assets
                    #:locales '("ar" "be"
                                "bg"
                                "ca"
                                "cs"
                                "da"
                                "de"
                                "el"
                                "es-ES"
                                "fa"
                                "fi"
                                "fr"
                                "ga-IE"
                                "he"
                                "hu"
                                "id"
                                "is"
                                "it"
                                "ja"
                                "ka"
                                "ko"
                                "lt"
                                "mk"
                                "ms"
                                "my"
                                "nb-NO"
                                "nl"
                                "pl"
                                "pt-BR"
                                "pt-PT"
                                "ro"
                                "ru"
                                "sq"
                                "sv-SE"
                                "th"
                                "tr"
                                "uk"
                                "vi"
                                "zh-CN"
                                "zh-TW")
                    #:build-date "20261207140000"
                    #:base-browser-version "16.0.4"))
         ;; Bind inputs before evaluating the inherited arguments.  Guix's
         ;; phases use this-package-input for Tor's geoip data and locales.
         ;; Evaluating the upstream arguments first captures the old inputs.
         (base (package
                 (inherit upstream)
                 (inputs (modify-inputs (package-inputs upstream)
                           (replace "firefox-locales"
                                    torbrowser-firefox-locales)
                           (replace "tor-client" torbrowser-tor-client)
                           ;; Firefox 153.9.0esr requires ICU >= 78.1; the
                           ;; baseline still ships ICU 76.1 in make-torbrowser.
                           (replace "icu4c" icu4c:icu4c-78))))))
    (package
      (inherit base)
      (version "16.0.4")
      (source
       (origin
         (inherit (package-source base))
         (uri (string-append
               "https://archive.torproject.org/tor-package-archive/torbrowser/"
               version
               "/src-firefox-tor-browser-153.9.0esr-16.0-1-build2.tar.xz"))
         (sha256
          (base32 "00imdyb1kc7hrd7ahk85rwvpv6wjf6zlip6sdsaw9ajbcsargpy4"))))
      (arguments
       (substitute-keyword-arguments (package-arguments base)
         ((#:configure-flags flags
           #~'())
          #~(append #$flags
                    (list "--enable-lto=thin")))))
      ;; Tor Browser 16.0.4 (Firefox 153.9.0esr) requires cbindgen >= 0.29.4;
      ;; the Guix baseline still pins rust-cbindgen-0.28 in make-torbrowser.
      (native-inputs (modify-inputs (package-native-inputs base)
                       (replace "rust-cbindgen"
                                rust-apps:rust-cbindgen-0.29)))
      (propagated-inputs (modify-inputs (package-propagated-inputs base)
                           (replace "noscript-icecat" torbrowser-noscript))))))
