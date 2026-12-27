;;; SPDX-License-Identifier: GPL-3.0-or-later
;;; Copyright © 2026 Cristian Cezar Moisés <sac@securityops.co>

(define-module (securityops packages fonts)
  #:use-module (guix packages)
  #:use-module (guix gexp)
  #:use-module (guix build-system copy)
  #:use-module ((guix licenses) #:prefix license:))

(define-public font-securityops
  (package
    (name "font-securityops")
    (version "0.2.2")
    ;; Only the eight rights-holder-approved TTFs and notices are vendored.
    ;; The private editable font sources are not included.
    (source (local-file "sources/font-securityops-0.2.2"
                        #:recursive? #t))
    (build-system copy-build-system)
    (arguments
     (list
      #:install-plan
      #~'(("fonts/" "share/fonts/truetype/securityops/")
          ("LICENSE" "share/doc/font-securityops/LICENSE")
          ("NOTICE.md" "share/doc/font-securityops/NOTICE.md")
          ("SHA256SUMS" "share/doc/font-securityops/SHA256SUMS"))
      #:phases
      #~(modify-phases %standard-phases
          (add-after 'unpack 'verify-release
            (lambda _
              (invoke "sha256sum" "--check" "SHA256SUMS"))))))
    (home-page "https://securityops.co")
    (synopsis "Security Ops typeface for interfaces, titles and terminal text")
    (description
     "Security Ops Typeface includes Display and Text faces in regular and
bold, plus Mono in regular, bold, italic and bold italic.  Version 0.2.2
reduces the Mono cell advance from 540 to 450 units while preserving fixed
widths.  This package installs the original verified TrueType binaries;
it does not regenerate the font or include private editable sources.
Distribution is authorized by the copyright holder through the Security Ops
channel and build farm.  The original all-rights-reserved notice is preserved.")
    (license (license:license
              "Security Ops® — All rights reserved"
              "https://securityops.co"
              "Copyright © 2026 Security Ops®. Official channel and build-farm distribution authorized by the rights holder; no third-party redistribution grant."))))
