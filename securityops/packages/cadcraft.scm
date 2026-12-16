;;; CADCraft official Linux binaries, repackaged for SecurityOps.
;;; Upstream and third-party notices are installed under share/doc/cadcraft.
(define-module (securityops packages cadcraft)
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
           "https://github.com/storytold/cadcraft"
           "Official upstream binary; source code is MIT or Apache-2.0 while the ArtCraft brand assets carry separate non-free terms."))

(define %cadcraft-egui-commit "b9770908e0f304896f9658d239a7b29cf8af1564")

(define-public cadcraft
  (package
    (name "cadcraft")
    (version "0.21.0")
    (source
     (origin
       (method url-fetch)
       (uri (string-append
             "https://github.com/storytold/cadcraft/releases/download/v"
             version "/cadcraft-" version "-linux-x86_64.tar.gz"))
       (sha256
        (base32 "1x6z4hsm59al6rh744zjc6wjk64ahhxh2rsi8brz65x4wpksfdmn"))))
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
      (list "acadrust-source"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://static.crates.io/crates/acadrust/"
                    "acadrust-0.6.6.crate"))
              (sha256
               (base32 "18l97k6c11fr09b567k14bx31qxiz0agrqkwq5zwnlgil6gcj8w9"))))
      (list "source-docs"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://github.com/storytold/cadcraft/archive/"
                    "refs/tags/v0.21.0.tar.gz"))
              (sha256
               (base32 "1cjri66c18i1br9x974hxyq80r7kw2j5llrlrpjsypgzz0bfm674"))))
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
                    %cadcraft-egui-commit))
              (file-name (string-append "egui-" %cadcraft-egui-commit ".tar.gz"))
              (sha256
               (base32 "11d6cbmznsphyxwg2l8xxjbafkc9jbyfhgc4jmdnivxv34c2crdn"))))))
    (arguments
     (list
      #:install-plan
      #~'(("bin/" "libexec/cadcraft/")
          ("share/" "share/"))
      #:phases
      #~(modify-phases %standard-phases
          (delete 'strip)
          (delete 'validate-runpath)
          (add-after 'install 'install-source-notices
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output "/share/doc/cadcraft"))
                    (source-docs (assoc-ref inputs "source-docs")))
                (unless source-docs
                  (error "fixed CADCraft source archive missing"))
                (mkdir-p doc)
                (invoke "tar" "-xzf" source-docs "-C" doc
                        "--strip-components=1"
                        "cadcraft-0.21.0/NOTICE"
                        "cadcraft-0.21.0/ATTRIBUTION.md"
                        "cadcraft-0.21.0/LICENSE-MIT"
                        "cadcraft-0.21.0/LICENSE-APACHE"
                        "cadcraft-0.21.0/docs/brand/LICENSE-brand.txt"))))
          (add-after 'install-source-notices 'install-chromium-notice
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output
                                        "/share/doc/cadcraft/accesskit"))
                    (notice (assoc-ref inputs "accesskit-chromium-notice")))
                (unless notice
                  (error "fixed AccessKit Chromium notice missing"))
                (mkdir-p doc)
                (copy-file notice (string-append doc "/LICENSE.chromium")))))
          (add-after 'install-chromium-notice 'install-font-notices
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output
                                        "/share/doc/cadcraft/crates/"
                                        "epaint_default_fonts-0.37.0"))
                    (prefix (string-append "egui-" #$%cadcraft-egui-commit
                                           "/crates/epaint_default_fonts/"))
                    (fonts (assoc-ref inputs "egui-font-notices")))
                (unless fonts
                  (error "fixed epaint font source missing"))
                (mkdir-p doc)
                (apply invoke "tar" "-xzf" fonts "-C" doc "--strip-components=3"
                       (map (lambda (name) (string-append prefix "fonts/" name))
                            '("Hack-Regular.txt" "OFL.txt" "UFL.txt"
                              "emoji-icon-font-mit-license.txt"))))))
          (add-after 'install-font-notices 'install-acadrust-source
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let* ((doc (string-append #$output "/share/doc/cadcraft"))
                     (source (assoc-ref inputs "acadrust-source"))
                     (source-dir (string-append doc "/sources"))
                     (license-dir (string-append doc "/crates/acadrust-0.6.6")))
                (unless source
                  (error "fixed acadrust source archive missing"))
                (mkdir-p source-dir)
                (mkdir-p license-dir)
                (copy-file source
                           (string-append source-dir "/acadrust-0.6.6.crate"))
                (invoke "tar" "-xzf" source "-C" license-dir
                        "--strip-components=1" "acadrust-0.6.6/LICENSE")
                (call-with-output-file (string-append doc "/SOURCES.txt")
                  (lambda (port)
                    (display
                     (string-append
                      "CADCraft 0.21.0 official upstream binary, "
                      "repackaged with dependency source notices.\n"
                      "CADCraft DWG bridge uses acadrust 0.6.6 "
                      "on non-wasm targets.\n"
                      "acadrust source: "
                      "https://static.crates.io/crates/acadrust/"
                      "acadrust-0.6.6.crate\n"
                      "SHA-256: 8923c99ea1f151cb7fc17ce2fc14f8b1"
                      "e330fa22611e535602d985c0cc3c89a2\n"
                      "Local copy: sources/acadrust-0.6.6.crate\n"
                      "License: crates/acadrust-0.6.6/LICENSE\n"
                      "This crate is not proof of exact official "
                      "ELF provenance.\n")
                     port))))))
          (add-after 'install-acadrust-source 'create-launchers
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
                                             "ai.storyteller.cadcraft.desktop")))
                (mkdir-p bin)
                (for-each
                 (lambda (name)
                   (let ((launcher (string-append bin "/" name))
                         (original (string-append out "/libexec/cadcraft/" name)))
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
                 '("cadcraft" "cadcraft-cli"))
                (substitute* desktop
                  (("^Exec=cadcraft %F$")
                   (string-append "Exec=" bin "/cadcraft %F"))
                  (("^TryExec=cadcraft$")
                   (string-append "TryExec=" bin "/cadcraft"))))))
          (add-after 'create-launchers 'smoke-versions
            (lambda _
              (invoke (string-append #$output "/bin/cadcraft") "--version")
              (invoke (string-append #$output "/bin/cadcraft-cli")
                      "--version")))
          (add-after 'smoke-versions 'check-drawing-import
            (lambda _
              (use-modules (ice-9 popen) (rnrs io ports) (srfi srfi-13))
              (let ((cli (string-append #$output "/bin/cadcraft-cli"))
                    (state (string-append (getcwd) "/cadcraft-import-check")))
                (mkdir-p state)
                (setenv "CADCRAFT_CONFIG_DIR" state)
                (with-directory-excursion state
                  (invoke cli "sample" "bracket" "bracket.dxf")
                  (invoke cli "convert" "bracket.dxf" "bracket.dwg")
                  (for-each
                   (lambda (drawing)
                     (let* ((port (open-pipe* OPEN_READ cli "info" "--compact"
                                              drawing))
                            (summary (get-string-all port))
                            (status (close-pipe port)))
                       (unless (and (zero? status)
                                    (string-contains summary "\"entityCount\":46,")
                                    (string-contains summary "\"skipped\":{\"count\":0,"))
                         (error "CADCraft did not import the reference drawing"
                                drawing status summary))))
                   '("bracket.dxf" "bracket.dwg")))))))))
    (supported-systems '("x86_64-linux"))
    (synopsis "CADCraft CAD editor")
    (description
     "Official CADCraft 0.21.0 Linux binaries, repacked for Guix
and installed with the upstream source and third-party license notices.  The
application source is MIT or Apache-2.0; ArtCraft brand assets use separate
non-free terms.")
    (home-page "https://github.com/storytold/cadcraft")
    (license artcraft-license)))
