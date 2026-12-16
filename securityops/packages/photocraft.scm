;;; PhotoCraft official Linux binaries, repackaged for SecurityOps.
;;; Upstream and third-party notices are installed under share/doc/photocraft.
(define-module (securityops packages photocraft)
  #:use-module (guix packages)
  #:use-module (guix licenses)
  #:use-module (guix download)
  #:use-module (guix gexp)
  #:use-module (guix build-system copy)
  #:use-module (gnu packages base)
  #:use-module (gnu packages bash)
  #:use-module (gnu packages elf)
  #:use-module (gnu packages gcc)
  #:use-module (gnu packages glib)
  #:use-module (gnu packages gnome)
  #:use-module (gnu packages gl)
  #:use-module ((gnu packages freedesktop) #:prefix freedesktop:)
  #:use-module (gnu packages xdisorg)
  #:use-module (gnu packages xorg))

(define artcraft-license
  (license "ArtCraft proprietary"
           "https://github.com/storytold/photocraft"
           "Official upstream binary; source code is MIT or Apache-2.0 while the ArtCraft brand assets carry separate non-free terms."))

(define photocraft-egui-commit "c4550042e06a4bb43b2c453464b21e247e295dff")

(define-public photocraft
  (package
    (name "photocraft")
    (version "0.24.6")
    (source
     (origin
       (method url-fetch)
       (uri (string-append
             "https://github.com/storytold/photocraft/releases/download/v"
             version "/photocraft-" version "-linux-x86_64.tar.gz"))
       (sha256
        (base32 "0nbql8sjd07mfl4vfwvkfm7mks0i4smzmv288g1a708lvya2bzml"))))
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
      (list "patchelf" patchelf)
      (list "source-notices"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://github.com/storytold/photocraft/"
                    "archive/refs/tags/v" version ".tar.gz"))
              (sha256
               (base32 "0kf336sivjqy3h9qdxpf5j0ria4awp2h4zfwnqmqlawrpkmrfxnh"))))
      (list "egui-font-notices"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://codeload.github.com/storytold/egui/tar.gz/"
                    photocraft-egui-commit))
              (file-name (string-append "photocraft-egui-" photocraft-egui-commit
                                        ".tar.gz"))
              (sha256
               (base32 "1ih3clgnblv91zznj4p13qizspbi21pwn6dzk4zp08p81jwj4451"))))
      (list "accesskit-chromium-notice"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://raw.githubusercontent.com/AccessKit/accesskit/"
                    "f3026222559c7f5f46d8f25cb7404de68eb149f0/"
                    "LICENSE.chromium"))
              (sha256
               (base32 "024kxp0d8n75ib3x7nar6c7jkv3lnv2d6k5slr0vn6nvq7h24l44"))))
      (list "craft-libs-notices"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://codeload.github.com/storytold/craft-libs/tar.gz/"
                    "5645472602bd6021c93542c3706c83d58ee1795d"))
              (sha256
               (base32 "0plqhb8aryf44ik9nk9rjgn9isi13yrbs72rvjl5b7gdyk9ixr79"))))
      (list "translation-notices"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://codeload.github.com/storytold/craft-i18n/tar.gz/"
                    "e56d26244bbac099bfd42e23fb12f78a4be418a7"))
              (sha256
               (base32 "054qfs82v693dfqxqpl0wpgzrk4wkm80875nsk7add8a73qyh0jz"))))
      (list "winprint-gdi-license"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://codeload.github.com/storytold/winprint.rs/tar.gz/"
                    "96e4a323c54622a05e907c27cb90feb36fb380c7"))
              (sha256
               (base32 "04p6l0504sfwiwplcb9j8pxhlzv8mppw70hx9ws34z6i9zylbxgc"))))))
    (arguments
     (list
      #:install-plan
      #~'(("bin/" "libexec/photocraft/")
          ("share/" "share/"))
      #:phases
      #~(modify-phases %standard-phases
          (delete 'strip)
          (delete 'validate-runpath)
          (add-after 'install 'install-notices
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output "/share/doc/photocraft"))
                    (source (assoc-ref inputs "source-notices"))
                    (fonts (assoc-ref inputs "egui-font-notices")))
                (mkdir-p doc)
                (invoke
                 "tar" "-xzf" source "-C" doc "--strip-components=1"
                 "photocraft-0.24.6/NOTICE"
                 "photocraft-0.24.6/ATTRIBUTION.md"
                 "photocraft-0.24.6/LICENSE-APACHE"
                 "photocraft-0.24.6/LICENSE-MIT"
                 "photocraft-0.24.6/assets/fonts/OFL-Inter.txt"
                 "photocraft-0.24.6/assets/fonts/OFL-JetBrainsMono.txt"
                 "photocraft-0.24.6/assets/icons/LICENSE-lucide.txt"
                 "photocraft-0.24.6/assets/icons/LICENSE-noun-magnetic-lasso.txt"
                 "photocraft-0.24.6/assets/icons/LICENSE-symmetry-axes.txt"
                 "photocraft-0.24.6/assets/dict/LICENSE-SCOWL.txt"
                 "photocraft-0.24.6/assets/app-icon/LICENSE.txt"
                 "photocraft-0.24.6/crates/ui-egui/src/LICENSE-solarized.txt"
                 "photocraft-0.24.6/docs/brand/LICENSE-brand.txt")
                (let ((font-doc
                       (string-append doc "/crates/epaint_default_fonts-0.37.0")))
                  (mkdir-p font-doc)
                  (apply invoke "tar" "-xzf" fonts "-C" font-doc "--strip-components=3"
                         (map (lambda (filename)
                                (string-append "egui-" #$photocraft-egui-commit
                                               "/crates/epaint_default_fonts/fonts/" filename))
                              '("Hack-Regular.txt" "OFL.txt" "UFL.txt"
                                "egui-icons.txt" "emoji-icon-font-mit-license.txt")))))))
          (add-after 'install-notices 'install-chromium-notice
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output
                                        "/share/doc/photocraft/accesskit"))
                    (notice (assoc-ref inputs "accesskit-chromium-notice")))
                (unless notice
                  (error "fixed AccessKit Chromium notice missing"))
                (mkdir-p doc)
                (copy-file notice (string-append doc "/LICENSE.chromium")))))
          (add-after 'install-chromium-notice 'install-git-notices
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((base (string-append #$output
                                         "/share/doc/photocraft/git-sources")))
                (for-each
                 (lambda (entry)
                   (let* ((key (car entry))
                          (relative (cadr entry))
                          (prefix (caddr entry))
                          (names (cadddr entry))
                          (archive (assoc-ref inputs key))
                          (target (string-append base "/" relative)))
                     (unless archive
                       (error "pinned Git source notices missing" key))
                     (mkdir-p target)
                     (apply invoke
                            (append
                             (list "tar" "-xzf" archive "-C" target
                                   "--strip-components=1")
                             (map (lambda (name)
                                    (string-append prefix name))
                                  names)))))
                 '(("craft-libs-notices"
                    "craft-libs/5645472602bd6021c93542c3706c83d58ee1795d"
                    "craft-libs-5645472602bd6021c93542c3706c83d58ee1795d/"
                    ("NOTICE" "ATTRIBUTION.md" "LICENSE-MIT" "LICENSE-APACHE"
                     "licenses/pdf-backend/hayro-interpret/assets/LICENSE_FOXIT"))
                   ("translation-notices"
                    "craft-i18n/e56d26244bbac099bfd42e23fb12f78a4be418a7"
                    "craft-i18n-e56d26244bbac099bfd42e23fb12f78a4be418a7/"
                    ("ATTRIBUTION.md" "LICENSE-MIT" "LICENSE-APACHE"))
                   ("winprint-gdi-license"
                    "winprint.rs/96e4a323c54622a05e907c27cb90feb36fb380c7"
                    "winprint.rs-96e4a323c54622a05e907c27cb90feb36fb380c7/"
                    ("LICENSE.md")))))))
          (add-after 'install-git-notices 'create-launchers
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils) (ice-9 format) (srfi srfi-13))
              (let* ((out #$output)
                     (shell (search-input-file inputs "/bin/sh"))
                     (loader (search-input-file inputs "/lib/ld-linux-x86-64.so.2"))
                     (gcc-lib (search-input-file inputs "/lib/libgcc_s.so.1"))
                     (library-path
                      (string-join
                       (append
                        (list (dirname loader) (dirname gcc-lib))
                        (map (lambda (name)
                               (string-append (assoc-ref inputs name) "/lib"))
                             '("dbus" "libx11" "libxcb" "libxcursor" "libxi"
                               "libxkbcommon" "mesa" "wayland"))) ":"))
                     (bin (string-append out "/bin")))
                (mkdir-p bin)
                (for-each
                 (lambda (name)
                   (let ((launcher (string-append bin "/" name))
                         (original (string-append out "/libexec/photocraft/" name)))
                     (unless (file-exists? original)
                       (error "official binary missing" name))
                     ;; PhotoCraft can restart its own executable with arguments.
                     (chmod original #o755)
                     (invoke "patchelf" "--set-interpreter" loader original)
                     (call-with-output-file launcher
                       (lambda (port)
                         (format port
                                 (string-append "#!~a~%"
                                                "LD_LIBRARY_PATH=~a; "
                                                "export LD_LIBRARY_PATH~%"
                                  "PATH=" #$(file-append zenity "/bin") ":$PATH; export PATH~%"
                                                "exec \"~a\" \"$@\"~%")
                                 shell library-path original)))
                     (chmod launcher #o755)))
                 '("photocraft" "photocraft-cli")))))
          (add-after 'create-launchers 'smoke-cli
            (lambda _
              (invoke (string-append #$output "/bin/photocraft-cli") "--version")
              (invoke (string-append #$output "/bin/photocraft") "--version"))))))
    (supported-systems '("x86_64-linux"))
    (synopsis "PhotoCraft native image editor")
    (description
     "Official PhotoCraft Linux binaries, repacked for Guix
and installed with the upstream source and third-party license notices.  The
application source is MIT or Apache-2.0; ArtCraft brand assets use separate
non-free terms.")
    (home-page "https://github.com/storytold/photocraft")
    (license artcraft-license)))

