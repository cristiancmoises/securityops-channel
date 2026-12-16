;;; DeckCraft official Linux binaries, repackaged for SecurityOps.
;;; Upstream and third-party notices are installed under share/doc/deckcraft.
(define-module (securityops packages deckcraft)
  #:use-module (guix packages)
  #:use-module (guix licenses)
  #:use-module (guix download)
  #:use-module (guix gexp)
  #:use-module (guix build-system copy)
  #:use-module (gnu packages base)
  #:use-module (gnu packages bash)
  #:use-module (gnu packages gcc)
  #:use-module (gnu packages glib)
  #:use-module (gnu packages gnome)
  #:use-module (gnu packages gl)
  #:use-module ((gnu packages freedesktop) #:prefix freedesktop:)
  #:use-module (gnu packages linux)
  #:use-module (gnu packages xdisorg)
  #:use-module (gnu packages xorg))

(define artcraft-license
  (license "ArtCraft proprietary"
           "https://github.com/storytold/deckcraft"
           "Official upstream binary; source code is MIT or Apache-2.0 while the ArtCraft brand assets carry separate non-free terms."))

(define deckcraft-egui-commit "b9770908e0f304896f9658d239a7b29cf8af1564")

(define-public deckcraft
  (package
    (name "deckcraft")
    (version "0.20.0")
    (source
     (origin
       (method url-fetch)
       (uri (string-append
             "https://github.com/storytold/deckcraft/releases/download/v"
             version "/deckcraft-" version "-linux-x86_64.tar.gz"))
       (sha256
        (base32 "1j10v43hn4jwqniapbjrmkp5s0lslfm34ggw1ni8lnabk75pd8iv"))))
    (build-system copy-build-system)
    (inputs
     `(("glibc" ,glibc)
       ("gcc:lib" ,gcc "lib")
       ("dbus" ,dbus)
       ("zenity" ,zenity)
       ("bash-minimal" ,bash-minimal)
       ("alsa-lib" ,alsa-lib)
       ("libx11" ,libx11)
       ("libxcb" ,libxcb)
       ("libxcursor" ,libxcursor)
       ("libxi" ,libxi)
       ("libxkbcommon" ,libxkbcommon)
       ("mesa" ,mesa)
       ("wayland" ,freedesktop:wayland)))
    (native-inputs
     (list
      (list "symphonia-source"
            (origin
              (method url-fetch)
              (uri "https://github.com/pdeljanov/Symphonia/archive/refs/tags/v0.5.5.tar.gz")
              (sha256
               (base32 "0h54mhsq4cd1pdwsdracyb1hrlwyp941rk5mnnw85wwy8lfqppn9"))))
      (list "source-docs"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://github.com/storytold/deckcraft/archive/refs/"
                    "tags/v" version ".tar.gz"))
              (sha256
               (base32 "0di49ysv6cvypkm7bis3lvhmkjqvj8br0vsf182mvrry3kksbv1y"))))
      (list "egui-font-notices"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://codeload.github.com/storytold/egui/tar.gz/"
                    deckcraft-egui-commit))
              (file-name (string-append "deckcraft-egui-" deckcraft-egui-commit
                                        ".tar.gz"))
              (sha256
               (base32 "11d6cbmznsphyxwg2l8xxjbafkc9jbyfhgc4jmdnivxv34c2crdn"))))
      (list "accesskit-chromium-notice"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://raw.githubusercontent.com/AccessKit/accesskit/"
                    "ce8164ba92995cfa86005b6259115e08c8244253/"
                    "LICENSE.chromium"))
              (sha256
               (base32 "024kxp0d8n75ib3x7nar6c7jkv3lnv2d6k5slr0vn6nvq7h24l44"))))))
    (arguments
     (list
      #:install-plan
      #~'(("bin/" "libexec/deckcraft/")
          ("share/" "share/"))
      #:phases
      #~(modify-phases %standard-phases
          (delete 'strip)
          (delete 'validate-runpath)
          (add-after 'install 'install-notices
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output "/share/doc/deckcraft"))
                    (source-docs (assoc-ref inputs "source-docs"))
                    (fonts (assoc-ref inputs "egui-font-notices")))
                (unless source-docs
                  (error "fixed DeckCraft source archive missing"))
                (unless fonts
                  (error "fixed epaint font source missing"))
                (mkdir-p doc)
                (invoke "tar" "-xzf" source-docs "-C" doc
                        "--strip-components=1"
                        "deckcraft-0.20.0/NOTICE"
                        "deckcraft-0.20.0/ATTRIBUTION.md"
                        "deckcraft-0.20.0/LICENSE-MIT"
                        "deckcraft-0.20.0/LICENSE-APACHE"
                        "deckcraft-0.20.0/docs/brand/LICENSE-brand.txt"
                        "deckcraft-0.20.0/licenses/pdf-writer/LICENSE-ICC.txt")
                (let ((font-doc (string-append
                                 doc "/crates/epaint_default_fonts-0.37.0")))
                  (mkdir-p font-doc)
                  (apply invoke "tar" "-xzf" fonts "-C" font-doc "--strip-components=3"
                         (map (lambda (filename)
                                (string-append "egui-" #$deckcraft-egui-commit
                                               "/crates/epaint_default_fonts/fonts/" filename))
                              '("Hack-Regular.txt" "OFL.txt" "UFL.txt"
                                "egui-icons.txt" "emoji-icon-font-mit-license.txt")))))))
          (add-after 'install-notices 'install-chromium-notice
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output
                                        "/share/doc/deckcraft/accesskit"))
                    (notice (assoc-ref inputs "accesskit-chromium-notice")))
                (unless notice
                  (error "fixed AccessKit Chromium notice missing"))
                (mkdir-p doc)
                (copy-file notice (string-append doc "/LICENSE.chromium")))))
          (add-after 'install-chromium-notice 'install-symphonia-notices
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let* ((doc (string-append #$output "/share/doc/deckcraft"))
                     (source (assoc-ref inputs "symphonia-source"))
                     (source-dir (string-append doc "/sources"))
                     (license-dir (string-append doc "/crates/symphonia-0.5.5")))
                (unless source
                  (error "fixed Symphonia source archive missing"))
                (mkdir-p source-dir)
                (mkdir-p license-dir)
                (copy-file source (string-append source-dir "/Symphonia-v0.5.5.tar.gz"))
                (invoke "tar" "-xzf" source "-C" license-dir
                        "--strip-components=1" "Symphonia-0.5.5/LICENSE")
                (call-with-output-file (string-append doc "/SOURCES.txt")
                  (lambda (port)
                    (display
                     (string-append
                      "DeckCraft 0.20.0 official upstream binary, repackaged with dependency source notices.\n"
                      "Symphonia 0.5.5 upstream tag source: "
                      "https://github.com/pdeljanov/Symphonia/archive/refs/tags/v0.5.5.tar.gz\n"
                      "Local copy: sources/Symphonia-v0.5.5.tar.gz\n"
                      "License: crates/symphonia-0.5.5/LICENSE\n"
                      "This upstream tag is not proof of exact official ELF provenance.\n")
                     port))))))
          (add-after 'install-symphonia-notices 'create-launchers
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils) (ice-9 format) (srfi srfi-13))
              (let* ((out #$output)
                     (shell (search-input-file inputs "/bin/sh"))
                     (loader (search-input-file inputs
                                                "/lib/ld-linux-x86-64.so.2"))
                     (gcc-lib (search-input-file inputs "/lib/libgcc_s.so.1"))
                     (alsa (search-input-file inputs "/lib/libasound.so.2"))
                     (library-path
                      (string-join
                       (append
                        (list (dirname loader) (dirname gcc-lib)
                              (dirname alsa))
                        (map (lambda (name)
                               (string-append (assoc-ref inputs name) "/lib"))
                             '("dbus" "libx11" "libxcb" "libxcursor" "libxi"
                               "libxkbcommon" "mesa" "wayland")))
                       ":"))
                     (bin (string-append out "/bin")))
                (mkdir-p bin)
                (for-each
                 (lambda (name)
                   (let ((launcher (string-append bin "/" name))
                         (original (string-append
                                    out "/libexec/deckcraft/" name)))
                     (unless (file-exists? original)
                       (error "official binary missing" name))
                     (call-with-output-file launcher
                       (lambda (port)
                         (format port
                                 (string-append
                                  "#!~a~%"
                                  "LD_LIBRARY_PATH=~a; export LD_LIBRARY_PATH~%"
                                  "PATH=" #$(file-append zenity "/bin") ":$PATH; export PATH~%"
                                  "exec ~a --library-path ~a ~a \"$@\"~%")
                                 shell library-path loader library-path
                                 original)))
                     (chmod launcher #o755)))
                 '("deckcraft" "deckcraft-cli")))))
          (add-after 'create-launchers 'smoke-versions
            (lambda _
              (invoke (string-append #$output "/bin/deckcraft") "--version")
              (invoke (string-append #$output "/bin/deckcraft-cli")
                      "--version"))))))
    (supported-systems '("x86_64-linux"))
    (synopsis "DeckCraft slide editor")
    (description
     "Official DeckCraft Linux binaries, repacked without modification
and installed with the upstream source and third-party license notices.  The
application source is MIT or Apache-2.0; ArtCraft brand assets use separate
non-free terms.")
    (home-page "https://github.com/storytold/deckcraft")
    (license artcraft-license)))
