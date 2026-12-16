;;; LightCraft official Linux binaries, repackaged for SecurityOps.
;;; Upstream and third-party notices are installed under share/doc/lightcraft.
(define-module (securityops packages lightcraft)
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
  #:use-module (gnu packages xdisorg)
  #:use-module (gnu packages xorg))

(define artcraft-license
  (license "ArtCraft proprietary"
           "https://github.com/storytold/lightcraft"
           "Official upstream binary; source code is MIT or Apache-2.0 while the ArtCraft brand assets carry separate non-free terms."))

(define lightcraft-egui-commit "07c20531f89717e461c0f387dd1f9649553f9321")

(define-public lightcraft
  (package
    (name "lightcraft")
    (version "0.23.0")
    (source
     (origin
       (method url-fetch)
       (uri (string-append
             "https://github.com/storytold/lightcraft/releases/download/v"
             version "/lightcraft-" version "-linux-x86_64.tar.gz"))
       (sha256
        (base32 "0szi2zh5qz313f3qy0bq4wq5m9mf8injddb2yygw7vzqk26i93i2"))))
    (build-system copy-build-system)
    (inputs
     `(("glibc" ,glibc)
       ("gcc:lib" ,gcc "lib")
       ("dbus" ,dbus)
       ("zenity" ,zenity)
       ("bash-minimal" ,bash-minimal)
       ("libx11" ,libx11)
       ("libxcb" ,libxcb)
       ("libxcursor" ,libxcursor)
       ("libxi" ,libxi)
       ("libxkbcommon" ,libxkbcommon)
       ("mesa" ,mesa)
       ("wayland" ,freedesktop:wayland)))
    (native-inputs
     (list
      (list "source-docs"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://github.com/storytold/lightcraft/archive/"
                    "refs/tags/v" version ".tar.gz"))
              (sha256
               (base32 "0xpibc5xxsgcgadafx5nj75anvbhqs10pcvsw4awxp0zxyzxz7sj"))))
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
                    lightcraft-egui-commit))
              (file-name (string-append "lightcraft-egui-" lightcraft-egui-commit
                                        ".tar.gz"))
              (sha256
               (base32 "0s9mxa7nafqxbj63f0w2wlib82yd1xiq1hj5wmwdp12ah00gdmm0"))))))
    (arguments
     (list
      #:install-plan
      #~'(("bin/" "libexec/lightcraft/")
          ("share/" "share/"))
      #:phases
      #~(modify-phases %standard-phases
          (delete 'strip)
          (delete 'validate-runpath)
          (add-after 'install 'install-source-notices
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output "/share/doc/lightcraft"))
                    (source-docs (assoc-ref inputs "source-docs")))
                (unless source-docs
                  (error "fixed LightCraft source archive missing"))
                (mkdir-p doc)
                (invoke "tar" "-xzf" source-docs "-C" doc
                        "--strip-components=1"
                        "lightcraft-0.23.0/NOTICE"
                        "lightcraft-0.23.0/LICENSE-MIT"
                        "lightcraft-0.23.0/LICENSE-APACHE"
                        "lightcraft-0.23.0/assets/ATTRIBUTION.md"
                        "lightcraft-0.23.0/assets/app-icon/LICENSE.txt"
                        "lightcraft-0.23.0/assets/fonts/OFL-Inter.txt"
                        "lightcraft-0.23.0/docs/brand/LICENSE-brand.txt"))))
          (add-after 'install-source-notices 'install-chromium-notice
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output
                                        "/share/doc/lightcraft/accesskit"))
                    (notice (assoc-ref inputs "accesskit-chromium-notice")))
                (unless notice
                  (error "fixed AccessKit Chromium notice missing"))
                (mkdir-p doc)
                (copy-file notice (string-append doc "/LICENSE.chromium")))))
          (add-after 'install-chromium-notice 'install-font-notices
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output
                                        "/share/doc/lightcraft/crates/"
                                        "epaint_default_fonts-0.37.0"))
                    (fonts (assoc-ref inputs "egui-font-notices")))
                (unless fonts
                  (error "fixed epaint font source missing"))
                (mkdir-p doc)
                (apply invoke "tar" "-xzf" fonts "-C" doc "--strip-components=3"
                       (map (lambda (filename)
                              (string-append "egui-" #$lightcraft-egui-commit
                                             "/crates/epaint_default_fonts/fonts/" filename))
                            '("Hack-Regular.txt" "OFL.txt" "UFL.txt"
                              "egui-icons.txt" "emoji-icon-font-mit-license.txt"))))))
          (add-after 'install-font-notices 'create-launchers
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
                             '("dbus" "libx11" "libxcb" "libxcursor" "libxi"
                               "libxkbcommon" "mesa" "wayland")))
                       ":"))
                     (bin (string-append out "/bin")))
                (mkdir-p bin)
                (for-each
                 (lambda (name)
                   (let ((launcher (string-append bin "/" name))
                         (original (string-append
                                    out "/libexec/lightcraft/" name)))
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
                 '("lightcraft" "lightcraft-cli")))))
          (add-after 'create-launchers 'smoke-versions
            (lambda _
              (invoke (string-append #$output "/bin/lightcraft") "--version")
              (invoke (string-append #$output "/bin/lightcraft-cli")
                      "--version"))))))
    (supported-systems '("x86_64-linux"))
    (synopsis "LightCraft photo editor")
    (description
     "Official LightCraft Linux binaries, repacked without modification
and installed with the upstream source and third-party license notices.  The
application source is MIT or Apache-2.0; ArtCraft brand assets use separate
non-free terms.")
    (home-page "https://github.com/storytold/lightcraft")
    (license artcraft-license)))
