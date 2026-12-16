;;; EffectCraft official Linux binaries, repackaged for SecurityOps.
;;; Upstream and third-party notices are installed under share/doc/effectcraft.
(define-module (securityops packages effectcraft)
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
           "https://github.com/storytold/effectcraft"
           "Official upstream binary; source code is MIT or Apache-2.0 while the ArtCraft brand assets carry separate non-free terms."))

(define effectcraft-egui-commit "b9770908e0f304896f9658d239a7b29cf8af1564")

(define-public effectcraft
  (package
    (name "effectcraft")
    (version "0.26.0")
    (source
     (origin
       (method url-fetch)
       (uri (string-append
             "https://github.com/storytold/effectcraft/releases/download/v"
             version "/effectcraft-" version "-linux-x86_64.tar.gz"))
       (sha256
        (base32 "0mrpqzzgdbcgyqh2smmx9w5x0wfgm55511z3an5hmfsszmg06xni"))))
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
                    "https://github.com/storytold/effectcraft/archive/"
                    "refs/tags/v" version ".tar.gz"))
              (sha256
               (base32 "1isfjpas08l3ff0469v70gkbc3jk4h7dhnfh2jn582qrl04cffy6"))))
      (list "accesskit-chromium-notice"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://raw.githubusercontent.com/AccessKit/accesskit/"
                    "ce8164ba92995cfa86005b6259115e08c8244253/"
                    "LICENSE.chromium"))
              (sha256
               (base32 "024kxp0d8n75ib3x7nar6c7jkv3lnv2d6k5slr0vn6nvq7h24l44"))))
      (list "egui-font-notices"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://codeload.github.com/storytold/egui/tar.gz/"
                    effectcraft-egui-commit))
              (file-name (string-append "effectcraft-egui-" effectcraft-egui-commit
                                        ".tar.gz"))
              (sha256
               (base32 "11d6cbmznsphyxwg2l8xxjbafkc9jbyfhgc4jmdnivxv34c2crdn"))))))
    (arguments
     (list
      #:install-plan
      #~'(("bin/" "libexec/effectcraft/")
          ("share/" "share/"))
      #:phases
      #~(modify-phases %standard-phases
          (delete 'strip)
          (delete 'validate-runpath)
          (add-after 'install 'install-source-notices
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output "/share/doc/effectcraft"))
                    (source-docs (assoc-ref inputs "source-docs")))
                (unless source-docs
                  (error "fixed EffectCraft source archive missing"))
                (mkdir-p doc)
                (invoke "tar" "-xzf" source-docs "-C" doc
                        "--strip-components=1"
                        "effectcraft-0.26.0/NOTICE"
                        "effectcraft-0.26.0/ATTRIBUTION.md"
                        "effectcraft-0.26.0/LICENSE-MIT"
                        "effectcraft-0.26.0/LICENSE-APACHE")
                (invoke "tar" "-xzf" source-docs "-C" doc
                        "--strip-components=3"
                        "effectcraft-0.26.0/docs/brand/LICENSE-brand.txt"
                        "effectcraft-0.26.0/assets/app-icon/LICENSE.txt"
                        "effectcraft-0.26.0/assets/fonts/OFL-Inter.txt"
                        "effectcraft-0.26.0/assets/fonts/OFL-NotoSerif.txt"
                        "effectcraft-0.26.0/assets/fonts/OFL-NotoSansSymbols2.txt"
                        "effectcraft-0.26.0/assets/fonts/OFL-JetBrainsMono.txt"))))
          (add-after 'install-source-notices 'install-chromium-notice
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output
                                        "/share/doc/effectcraft/accesskit"))
                    (notice (assoc-ref inputs "accesskit-chromium-notice")))
                (unless notice
                  (error "fixed AccessKit Chromium notice missing"))
                (mkdir-p doc)
                (copy-file notice (string-append doc "/LICENSE.chromium")))))
          (add-after 'install-chromium-notice 'install-font-notices
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output
                                        "/share/doc/effectcraft/crates/"
                                        "epaint_default_fonts-0.37.0"))
                    (fonts (assoc-ref inputs "egui-font-notices")))
                (unless fonts
                  (error "fixed epaint font source missing"))
                (mkdir-p doc)
                (apply invoke "tar" "-xzf" fonts "-C" doc "--strip-components=3"
                       (map (lambda (filename)
                              (string-append "egui-" #$effectcraft-egui-commit
                                             "/crates/epaint_default_fonts/fonts/" filename))
                            '("Hack-Regular.txt" "OFL.txt" "UFL.txt"
                              "egui-icons.txt" "emoji-icon-font-mit-license.txt"))))))
          (add-after 'install-font-notices 'install-symphonia-notices
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils) (ice-9 format))
              (let* ((doc (string-append #$output "/share/doc/effectcraft"))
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
                    (display "EffectCraft upstream Linux bundle\n\n" port)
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
                                             "ai.storyteller.effectcraft.desktop")))
                (mkdir-p bin)
                (for-each
                 (lambda (name)
                   (let ((launcher (string-append bin "/" name))
                         (original (string-append out "/libexec/effectcraft/" name)))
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
                 '("effectcraft" "effectcraft-cli"))
                (substitute* desktop
                  (("^Exec=effectcraft %F$")
                   (string-append "Exec=" bin "/effectcraft %F"))
                  (("^TryExec=effectcraft$")
                   (string-append "TryExec=" bin "/effectcraft"))))))
          (add-after 'create-launchers 'smoke-versions
            (lambda _
              (invoke (string-append #$output "/bin/effectcraft") "--version")
              (invoke (string-append #$output "/bin/effectcraft-cli")
                      "--version"))))))
    (supported-systems '("x86_64-linux"))
    (synopsis "EffectCraft compositor")
    (description
     "Official EffectCraft Linux binaries, repacked without modification
and installed with the upstream source and third-party license notices.  The
application source is MIT or Apache-2.0; ArtCraft brand assets use separate
non-free terms.")
    (home-page "https://github.com/storytold/effectcraft")
    (license artcraft-license)))
