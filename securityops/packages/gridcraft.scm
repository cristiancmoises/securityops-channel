;;; GridCraft official Linux binaries, repackaged for SecurityOps.
;;; Upstream and third-party notices are installed under share/doc/gridcraft.
(define-module (securityops packages gridcraft)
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
           "https://github.com/storytold/gridcraft"
           "Official upstream binary; source code is MIT or Apache-2.0 while the ArtCraft brand assets carry separate non-free terms."))

(define gridcraft-craft-libs-commit "8fa4db64a9bb943520259ea95331a303ba788f21")
(define gridcraft-egui-commit "b9770908e0f304896f9658d239a7b29cf8af1564")

(define-public gridcraft
  (package
    (name "gridcraft")
    (version "0.20.0")
    (source
     (origin
       (method url-fetch)
       (uri (string-append
             "https://github.com/storytold/gridcraft/releases/download/v"
             version "/gridcraft-" version "-linux-x86_64.tar.gz"))
       (sha256
        (base32 "0r9i4dbpymgmj30igmfc45xd6k6vjg5hjjqrqlm3hl4d2s0vp469"))))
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
                    "https://github.com/storytold/gridcraft/archive/refs/tags/"
                    "v" version ".tar.gz"))
              (sha256
               (base32 "06ibkcyj0q19cvpd0q1gzh81h2kmgag34qj9gz7d0fvcf6cmf72w"))))
      (list "craft-libs-notices"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://codeload.github.com/storytold/craft-libs/tar.gz/"
                    gridcraft-craft-libs-commit))
              (file-name (string-append "craft-libs-" gridcraft-craft-libs-commit
                                        ".tar.gz"))
              (sha256
               (base32 "0344ygliy60xys7yaphnzldbh32vz9hvfi2dx0j3psd2hqzmpk5c"))))
      (list "egui-font-notices"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://codeload.github.com/storytold/egui/tar.gz/"
                    gridcraft-egui-commit))
              (file-name (string-append "gridcraft-egui-" gridcraft-egui-commit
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
      #~'(("bin/" "libexec/gridcraft/")
          ("share/" "share/"))
      #:phases
      #~(modify-phases %standard-phases
          (delete 'strip)
          (delete 'validate-runpath)
          (add-after 'install 'install-source-notices
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output "/share/doc/gridcraft"))
                    (source-docs (assoc-ref inputs "source-docs"))
                    (prefix (string-append "gridcraft-" #$version "/")))
                (unless source-docs
                  (error "fixed GridCraft source archive missing"))
                (mkdir-p doc)
                (apply invoke "tar" "-xzf" source-docs "-C" doc
                       "--strip-components=1"
                       (map (lambda (path) (string-append prefix path))
                            '("NOTICE" "ATTRIBUTION.md" "LICENSE-MIT"
                              "LICENSE-APACHE" "assets/app-icon/LICENSE.txt"
                              "docs/brand/LICENSE-brand.txt"))))))
          (add-after 'install-source-notices 'install-craft-libs-notices
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append
                          #$output "/share/doc/gridcraft/craft-libs"))
                    (libs (assoc-ref inputs "craft-libs-notices"))
                    (prefix (string-append "craft-libs-"
                                           #$gridcraft-craft-libs-commit "/")))
                (unless libs
                  (error "fixed craft-libs archive missing"))
                (mkdir-p doc)
                (apply invoke "tar" "-xzf" libs "-C" doc
                       "--strip-components=1"
                       (map (lambda (path) (string-append prefix path))
                            '("NOTICE" "ATTRIBUTION.md" "LICENSE-MIT"
                              "LICENSE-APACHE"))))))
          (add-after 'install-craft-libs-notices 'install-font-notices
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output "/share/doc/gridcraft/crates/"
                                        "epaint_default_fonts-0.37.0"))
                    (fonts (assoc-ref inputs "egui-font-notices"))
                    (prefix (string-append "egui-" #$gridcraft-egui-commit
                                           "/crates/epaint_default_fonts/fonts/")))
                (unless fonts
                  (error "fixed epaint font source missing"))
                (mkdir-p doc)
                (apply invoke "tar" "-xzf" fonts "-C" doc "--strip-components=3"
                       (map (lambda (path) (string-append prefix path))
                            '("Hack-Regular.txt" "OFL.txt" "UFL.txt"
                              "emoji-icon-font-mit-license.txt"))))))
          (add-after 'install-font-notices 'install-chromium-notice
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output
                                        "/share/doc/gridcraft/accesskit"))
                    (notice (assoc-ref inputs "accesskit-chromium-notice")))
                (unless notice
                  (error "fixed AccessKit Chromium notice missing"))
                (mkdir-p doc)
                (copy-file notice (string-append doc "/LICENSE.chromium")))))
          (add-after 'install-chromium-notice 'create-launchers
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
                                    out "/libexec/gridcraft/" name)))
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
                 '("gridcraft" "gridcraft-cli")))))
          (add-after 'create-launchers 'smoke-versions
            (lambda _
              (invoke (string-append #$output "/bin/gridcraft") "--version")
              (invoke (string-append #$output "/bin/gridcraft-cli")
                      "--version")
              (invoke (string-append #$output "/bin/gridcraft-cli")
                      "eval" "=SUM(1,2,3)")))
          (add-after 'smoke-versions 'check-spreadsheet-import
            (lambda _
              (use-modules (ice-9 textual-ports))
              (let ((cli (string-append #$output "/bin/gridcraft-cli"))
                    (source "Import sample.csv")
                    (workbook "Saved sheet.xlsx")
                    (reopened "Reopened sheet.csv")
                    (cells "Nome,Quantidade\r\nCafé,3\r\nChá,8\r\n"))
                (call-with-output-file source
                  (lambda (port)
                    (set-port-encoding! port "UTF-8")
                    (display cells port)))
                (invoke cli "convert" source workbook)
                (invoke cli "convert" workbook reopened)
                (call-with-input-file reopened
                  (lambda (port)
                    (set-port-encoding! port "UTF-8")
                    (unless (equal? cells (get-string-all port))
                      (error "GridCraft changed cells during the import round trip"))))))))))
    (supported-systems '("x86_64-linux"))
    (synopsis "GridCraft spreadsheet")
    (description
     "Official GridCraft Linux binaries, repacked without modification
and installed with the upstream source and third-party license notices.  The
application source is MIT or Apache-2.0; ArtCraft brand assets use separate
non-free terms.")
    (home-page "https://github.com/storytold/gridcraft")
    (license artcraft-license)))
