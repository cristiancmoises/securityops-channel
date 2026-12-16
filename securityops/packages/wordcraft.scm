;;; WordCraft official Linux binaries, repackaged for SecurityOps.
;;; Upstream and third-party notices are installed under share/doc/wordcraft.
(define-module (securityops packages wordcraft)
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
           "https://github.com/storytold/wordcraft"
           "Official upstream binary; source code is MIT or Apache-2.0 while the ArtCraft brand assets carry separate non-free terms."))

(define wordcraft-egui-commit "c4550042e06a4bb43b2c453464b21e247e295dff")

(define-public wordcraft
  (package
    (name "wordcraft")
    (version "0.21.0")
    (source
     (origin
       (method url-fetch)
       (uri (string-append
             "https://github.com/storytold/wordcraft/releases/download/v"
             version "/wordcraft-" version "-linux-x86_64.tar.gz"))
       (sha256
        (base32 "1ryxnplw41aiba9fzjdmi18d0rzvhv7j74s336ykgvcfl698lln2"))))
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
       ("libxrandr" ,libxrandr)
       ("libxkbcommon" ,libxkbcommon)
       ("mesa" ,mesa)
       ("wayland" ,freedesktop:wayland)))
    (native-inputs
     (list
      (list "patchelf" patchelf)
      (list "source-docs"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://github.com/storytold/wordcraft/archive/refs/tags/"
                    "v" version ".tar.gz"))
              (sha256
               (base32 "1j4f6y6kzaaxssisdgsb619wvhbkvqi8pwjzp5n3d57fkidh6ykd"))))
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
                    wordcraft-egui-commit))
              (file-name (string-append "wordcraft-egui-" wordcraft-egui-commit
                                        ".tar.gz"))
              (sha256
               (base32 "1ih3clgnblv91zznj4p13qizspbi21pwn6dzk4zp08p81jwj4451"))))))
    (arguments
     (list
      #:install-plan
      #~'(("bin/" "libexec/wordcraft/")
          ("share/" "share/"))
      #:phases
      #~(modify-phases %standard-phases
          (delete 'strip)
          (delete 'validate-runpath)
          (add-after 'install 'install-source-notices
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output "/share/doc/wordcraft"))
                    (source-docs (assoc-ref inputs "source-docs"))
                    (prefix (string-append "wordcraft-" #$version "/")))
                (unless source-docs
                  (error "fixed WordCraft source archive missing"))
                (mkdir-p doc)
                (apply invoke "tar" "-xzf" source-docs "-C" doc
                       "--strip-components=1"
                       (map (lambda (path) (string-append prefix path))
                            '("NOTICE" "ATTRIBUTION.md" "LICENSE-MIT"
                              "LICENSE-APACHE")))
                (apply invoke "tar" "-xzf" source-docs "-C" doc
                       "--strip-components=3"
                       (map (lambda (path) (string-append prefix path))
                            '("docs/brand/LICENSE-brand.txt"
                              "assets/fonts/OFL-Inter.txt"
                              "assets/fonts/OFL-JetBrainsMono.txt"
                              "assets/fonts/OFL-SourceSans3.txt"
                              "assets/fonts/OFL-SourceSerif4.txt"))))))
          (add-after 'install-source-notices 'install-chromium-notice
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output
                                        "/share/doc/wordcraft/accesskit"))
                    (notice (assoc-ref inputs "accesskit-chromium-notice")))
                (unless notice
                  (error "fixed AccessKit Chromium notice missing"))
                (mkdir-p doc)
                (copy-file notice (string-append doc "/LICENSE.chromium")))))
          (add-after 'install-chromium-notice 'install-font-notices
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output
                                        "/share/doc/wordcraft/crates/"
                                        "epaint_default_fonts-0.37.0"))
                    (fonts (assoc-ref inputs "egui-font-notices"))
                    (prefix (string-append "egui-" #$wordcraft-egui-commit
                                           "/crates/epaint_default_fonts/fonts/")))
                (unless fonts
                  (error "fixed epaint font source missing"))
                (mkdir-p doc)
                (apply invoke "tar" "-xzf" fonts "-C" doc "--strip-components=3"
                       (map (lambda (path) (string-append prefix path))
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
                               "libxrandr" "libxkbcommon" "mesa" "wayland")))
                       ":"))
                     (bin (string-append out "/bin"))
                     (desktop (string-append out
                                             "/share/applications/"
                                             "ai.storyteller.wordcraft.desktop")))
                (mkdir-p bin)
                (for-each
                 (lambda (name)
                   (let ((launcher (string-append bin "/" name))
                         (original (string-append out "/libexec/wordcraft/" name)))
                     (unless (file-exists? original)
                       (error "official binary missing" name))
                     ;; Keep /proc/self/exe pointing at the application so
                     ;; it can start its document workers with the same binary.
                     (chmod original #o755)
                     (invoke "patchelf" "--set-interpreter" loader original)
                     (call-with-output-file launcher
                       (lambda (port)
                         (format port
                                 (string-append
                                  "#!~a~%"
                                  "LD_LIBRARY_PATH=~a; export LD_LIBRARY_PATH~%"
                                  "PATH=" #$(file-append zenity "/bin") ":$PATH; export PATH~%"
                                  "exec \"~a\" \"$@\"~%")
                                 shell library-path original)))
                     (chmod launcher #o755)))
                 '("wordcraft" "wordcraft-cli"))
                (substitute* desktop
                  (("^Exec=wordcraft %F$")
                   (string-append "Exec=" bin "/wordcraft %F"))
                  (("^TryExec=wordcraft$")
                   (string-append "TryExec=" bin "/wordcraft"))))))
          (add-after 'create-launchers 'smoke-versions
            (lambda _
              (invoke (string-append #$output "/bin/wordcraft") "--version")
              (invoke (string-append #$output "/bin/wordcraft-cli")
                      "--version")))
          (add-after 'smoke-versions 'check-document-import
            (lambda _
              (use-modules (ice-9 popen) (ice-9 textual-ports) (srfi srfi-13))
              (let ((cli (string-append #$output "/bin/wordcraft-cli"))
                    (source "Import sample.txt")
                    (document "Saved sample.docx")
                    (content "SecurityOps document fixture"))
                (call-with-output-file source
                  (lambda (port) (display content port) (newline port)))
                (invoke cli "convert" source document)
                (let* ((port (open-pipe* OPEN_READ cli "text" document))
                       (text (get-string-all port))
                       (status (close-pipe port)))
                  (unless (and (zero? status) (string? text)
                               (string-contains text content))
                    (error "WordCraft changed the text when reopening a DOCX")))))))))
    (supported-systems '("x86_64-linux"))
    (synopsis "WordCraft word processor")
    (description
     "Official WordCraft Linux binaries, repacked for Guix
and installed with the upstream source and third-party license notices.  The
application source is MIT or Apache-2.0; ArtCraft brand assets use separate
non-free terms.")
    (home-page "https://github.com/storytold/wordcraft")
    (license artcraft-license)))
