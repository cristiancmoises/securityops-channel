;;; FilmCraft official Linux binaries, repackaged for SecurityOps.
;;; Upstream and third-party notices are installed under share/doc/filmcraft.
(define-module (securityops packages filmcraft)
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
           "https://github.com/storytold/filmcraft"
           "Official upstream binary; source code is MIT or Apache-2.0 while the ArtCraft brand assets carry separate non-free terms."))

(define filmcraft-egui-commit "f5025284445ea19c35f746d96fc0b75468b3f560")

(define-public filmcraft
  (package
    (name "filmcraft")
    (version "0.21.1")
    (source
     (origin
       (method url-fetch)
       (uri (string-append
             "https://github.com/storytold/filmcraft/releases/download/v"
             version "/filmcraft-" version "-linux-x86_64.tar.gz"))
       (sha256
        (base32 "0wm1p68ipyvsqkqf6x3ha6fgnx77c6ybmcq375zvpv091cp8i7l9"))))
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
       ("libxrandr" ,libxrandr)
       ("libxkbcommon" ,libxkbcommon)
       ("mesa" ,mesa)
       ("wayland" ,freedesktop:wayland)))
    (native-inputs
     (list
      (list "symphonia-source"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://github.com/pdeljanov/Symphonia/archive/"
                    "refs/tags/v0.5.5.tar.gz"))
              (sha256
               (base32 "0h54mhsq4cd1pdwsdracyb1hrlwyp941rk5mnnw85wwy8lfqppn9"))))
      (list "symphonia-0.6-source"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://github.com/pdeljanov/Symphonia/archive/"
                    "refs/tags/v0.6.1.tar.gz"))
              (sha256
               (base32 "16hwfb68xsw5pap3d8a65m0bdz9jfa3pnqv8k4bkc6v9ypsqbxh9"))))
      (list "source-docs"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://github.com/storytold/filmcraft/archive/"
                    "refs/tags/v" version ".tar.gz"))
              (sha256
               (base32 "00a1a0g0y1xs5azvk4r14s0vv1qqwkfb1sj6f4c7svmrf07672jh"))))
      (list "accesskit-chromium-notice"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://raw.githubusercontent.com/AccessKit/accesskit/"
                    "f3026222559c7f5f46d8f25cb7404de68eb149f0/"
                    "LICENSE.chromium"))
              (sha256
               (base32 "024kxp0d8n75ib3x7nar6c7jkv3lnv2d6k5slr0vn6nvq7h24l44"))))
      (list "egui-font-notices"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://codeload.github.com/storytold/egui/tar.gz/"
                    filmcraft-egui-commit))
              (file-name (string-append "filmcraft-egui-" filmcraft-egui-commit
                                        ".tar.gz"))
              (sha256
               (base32 "0632d7x2zkad5ks4w1wdbd8bdz0lc9r8gm1n3zbcd7svva560sq6"))))))
    (arguments
     (list
      #:install-plan
      #~'(("bin/" "libexec/filmcraft/")
          ("share/" "share/"))
      #:phases
      #~(modify-phases %standard-phases
          (delete 'strip)
          (delete 'validate-runpath)
          (add-after 'install 'install-source-notices
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output "/share/doc/filmcraft"))
                    (source-docs (assoc-ref inputs "source-docs")))
                (unless source-docs
                  (error "fixed FilmCraft source archive missing"))
                (mkdir-p doc)
                (invoke "tar" "-xzf" source-docs "-C" doc
                        "--strip-components=1"
                        "filmcraft-0.21.1/NOTICE"
                        "filmcraft-0.21.1/ATTRIBUTION.md"
                        "filmcraft-0.21.1/LICENSE-MIT"
                        "filmcraft-0.21.1/LICENSE-APACHE"
                        "filmcraft-0.21.1/docs/brand/LICENSE-brand.txt"
                        "filmcraft-0.21.1/assets/app-icon/LICENSE.txt"
                        "filmcraft-0.21.1/assets/fonts/OFL-Inter.txt"
                        "filmcraft-0.21.1/assets/fonts/OFL-NotoSerif.txt"
                        "filmcraft-0.21.1/assets/fonts/OFL-JetBrainsMono.txt"))))
          (add-after 'install-source-notices 'install-chromium-notice
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output
                                        "/share/doc/filmcraft/accesskit"))
                    (notice (assoc-ref inputs "accesskit-chromium-notice")))
                (unless notice
                  (error "fixed AccessKit Chromium notice missing"))
                (mkdir-p doc)
                (copy-file notice (string-append doc "/LICENSE.chromium")))))
          (add-after 'install-chromium-notice 'install-font-notices
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output
                                        "/share/doc/filmcraft/crates/"
                                        "epaint_default_fonts-0.37.0"))
                    (fonts (assoc-ref inputs "egui-font-notices")))
                (unless fonts
                  (error "fixed epaint font source missing"))
                (mkdir-p doc)
                (apply invoke "tar" "-xzf" fonts "-C" doc "--strip-components=3"
                       (map (lambda (filename)
                              (string-append "egui-" #$filmcraft-egui-commit
                                             "/crates/epaint_default_fonts/fonts/" filename))
                            '("Hack-Regular.txt" "OFL.txt" "UFL.txt"
                              "egui-icons.txt" "emoji-icon-font-mit-license.txt"))))))
          (add-after 'install-font-notices 'install-symphonia-notices
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils) (ice-9 format))
              (let* ((doc (string-append #$output "/share/doc/filmcraft"))
                     (source-dir (string-append doc "/sources"))
                     (versions '(("0.5.5" "symphonia-source")
                                 ("0.6.1" "symphonia-0.6-source"))))
                (mkdir-p source-dir)
                (for-each
                 (lambda (entry)
                   (let* ((version (car entry))
                          (source (assoc-ref inputs (cadr entry)))
                          (stem (string-append "Symphonia-" version))
                          (license-dir (string-append doc "/crates/symphonia-"
                                                      version)))
                     (unless source
                       (error "fixed Symphonia source archive missing" version))
                     (mkdir-p license-dir)
                     (copy-file source (string-append source-dir "/Symphonia-v"
                                                      version ".tar.gz"))
                     (invoke "tar" "-xzf" source "-C" license-dir
                             "--strip-components=1"
                             (string-append stem "/LICENSE"))))
                 versions)
                (call-with-output-file (string-append doc "/SOURCES.txt")
                  (lambda (port)
                    (display "FilmCraft upstream Linux bundle\n\n" port)
                    (display "The release's Cargo.lock lists Symphonia 0.5.5 and 0.6.1.\n" port)
                    (for-each
                     (lambda (entry)
                       (let ((version (car entry)))
                         (format port
                                 "Symphonia ~a~%Source: https://github.com/pdeljanov/Symphonia/archive/refs/tags/v~a.tar.gz~%Local copy: sources/Symphonia-v~a.tar.gz~%License: crates/symphonia-~a/LICENSE~%~%"
                                 version version version version)))
                     versions)
                    (display "The sources correspond to the upstream tags listed above.\n"
                             port))))))
          (add-after 'install-symphonia-notices 'create-launchers
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils) (ice-9 format) (srfi srfi-13))
              (let* ((out #$output)
                     (shell (search-input-file inputs "/bin/sh"))
                     (loader (search-input-file inputs
                                                "/lib/ld-linux-x86-64.so.2"))
                     (gcc-lib (search-input-file inputs "/lib/libgcc_s.so.1"))
                     (library-path
                      (string-join
                       (append
                        (list (dirname loader) (dirname gcc-lib))
                        (map (lambda (name)
                               (string-append (assoc-ref inputs name) "/lib"))
                             '("dbus" "alsa-lib" "libx11" "libxcb" "libxcursor"
                               "libxi" "libxrandr" "libxkbcommon" "mesa"
                               "wayland")))
                       ":"))
                     (bin (string-append out "/bin"))
                     (desktop (string-append out
                                             "/share/applications/"
                                             "ai.storyteller.filmcraft.desktop")))
                (mkdir-p bin)
                (for-each
                 (lambda (name)
                   (let ((launcher (string-append bin "/" name))
                         (original (string-append out "/libexec/filmcraft/" name)))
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
                 '("filmcraft" "filmcraft-cli"))
                (substitute* desktop
                  (("^Exec=filmcraft %F$")
                   (string-append "Exec=" bin "/filmcraft %F"))
                  (("^TryExec=filmcraft$")
                   (string-append "TryExec=" bin "/filmcraft"))))))
          (add-after 'create-launchers 'smoke-versions
            (lambda _
              (invoke (string-append #$output "/bin/filmcraft") "--version")
              (invoke (string-append #$output "/bin/filmcraft-cli")
                      "--version"))))))
    (supported-systems '("x86_64-linux"))
    (synopsis "FilmCraft video editor")
    (description
     "Official FilmCraft Linux binaries, repacked without modification
and installed with the upstream source and third-party license notices.  The
application source is MIT or Apache-2.0; ArtCraft brand assets use separate
non-free terms.")
    (home-page "https://github.com/storytold/filmcraft")
    (license artcraft-license)))
