;;; SPDX-License-Identifier: GPL-3.0-or-later
;;; Copyright © 2026 Cristian Cezar Moisés <ethicalhacker@riseup.net>

;;; OpenJDK releases newer than those in the pinned Guix.
(define-module (securityops packages java)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix gexp)
  #:use-module (guix utils)
  #:use-module ((gnu packages) #:select (search-patches))
  #:use-module (gnu packages java))

;; OpenJDK 21.0.13.1, the November 2026 security update (tag jdk-21.0.13.1+2,
;; also jdk-21.0.13.1-ga).  Use that upstream release commit with Guix's OpenJDK
;; build.  ZAP uses its jdk output as a fixed runtime.
(define-public openjdk21-latest
  (package
    (inherit openjdk21)
    (version "21.0.13.1")
    ;; OpenJDK 21 accepts a boot JDK from the same feature line.  Reuse
    ;; Guix's OpenJDK 21 for compilation; it is not the runtime input.
    (native-inputs (modify-inputs (package-native-inputs openjdk21)
                     (replace "openjdk" openjdk21)))
    (arguments
     (substitute-keyword-arguments (package-arguments openjdk21)
       ((#:phases phases)
        #~(modify-phases #$phases
            (add-after 'unpack 'do-not-disable-new-dtags
              (lambda _
                ;; Guix's validate-runpath phase checks RUNPATH, not RPATH.
                (substitute* "make/autoconf/flags-cflags.m4"
                  ((" -Wl,--disable-new-dtags")
                   ""))))))))
    (source
     (origin
       (inherit (package-source openjdk21))
       (method url-fetch)
       (uri (string-append
             "https://codeload.github.com/openjdk/jdk21u/tar.gz/"
             "7a7090bd432d6e8b4e6106593957513a84e7add4"))
       (file-name (string-append "openjdk-" version ".tar.gz"))
       ;; jdk.internal.le already links with $ORIGIN in this release, so
       ;; Guix's openjdk-21-fix-rpath.patch no longer applies.
       (patches (search-patches "openjdk-15-xcursor-no-dynamic.patch"))
       (sha256
        (base32 "01yk8qp52291c27w8s7081fxg7b2ridj3v9qhkb6kd016sgz3xnv"))))))
