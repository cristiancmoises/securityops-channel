;;; SPDX-License-Identifier: GPL-3.0-or-later
;;; Explicit audio packages; importing this module does not enable services.

(define-module (securityops packages audio)
  #:use-module (guix gexp)
  #:use-module (guix download)
  #:use-module (guix git-download)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (guix packages)
  #:use-module (guix utils)
  #:use-module ((gnu packages linux) #:prefix guix:))

(define-public pipewire-latest
  (package
    (inherit guix:pipewire)
    (version "1.6.12")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://gitlab.freedesktop.org/pipewire/pipewire.git")
             ;; Upstream stable tag 1.6.12.
             (commit "d3069f761fe7d6e54980d55d59de22ce8cdf6bb4")))
       (file-name (git-file-name "pipewire" version))
       (sha256
        (base32 "0v20kw00jakb0lwf9f5wssrjhzq27afhvp9h2h8qvj7gd6q1hb8s"))))
    (arguments
     (substitute-keyword-arguments (package-arguments guix:pipewire)
       ((#:configure-flags flags
         #~'())
        #~(append #$flags
                  '("-Dtests=enabled")))))
    ;; Upstream LICENSE identifies the ALSA plugin and JACK server exceptions
    ;; to COPYING's MIT license; meson.build specifies their exact versions.
    (license (list license:expat license:lgpl2.1+ license:gpl2))))

(define-public wireplumber-latest
  (package
    ;; Keep the session manager on the same PipeWire API as pipewire-latest.
    (inherit guix:wireplumber)
    (version "0.5.19")
    (source
     (origin
       (method url-fetch)
       (uri (string-append
             "https://gitlab.freedesktop.org/pipewire/wireplumber/-/archive/"
             version "/wireplumber-" version ".tar.gz"))
       (file-name (string-append "wireplumber-" version ".tar.gz"))
       (sha256
        (base32 "03z879h44a6r26xkxb7zn1zrblyp8xz2mbayq01sjv2s7ap4wigr"))))
    (arguments
     (substitute-keyword-arguments (package-arguments guix:wireplumber)
       ((#:configure-flags flags
         #~'())
        #~(append #$flags
                  '("-Dtests=true" "-Ddbus-tests=true")))))
    (inputs (modify-inputs (package-inputs guix:wireplumber)
              (replace "pipewire" pipewire-latest)))))
