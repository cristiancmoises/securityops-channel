;;; PdfCraft official Linux binaries, repackaged for SecurityOps.
;;; Upstream and third-party notices are installed under share/doc/pdfcraft.
(define-module (securityops packages pdfcraft)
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
           "https://github.com/storytold/pdfcraft"
           "Official upstream binary; source code is MIT or Apache-2.0 while the ArtCraft brand assets carry separate non-free terms."))

(define pdfcraft-egui-commit "f5025284445ea19c35f746d96fc0b75468b3f560")

(define pdfcraft-import-fixture
  (plain-file "pdfcraft-import.pdf"
    (string-append
     "%PDF-1.4\n"
     "1 0 obj\n<< /Type /Catalog /Pages 2 0 R >>\nendobj\n"
     "2 0 obj\n<< /Type /Pages /Count 1 /Kids [3 0 R] >>\nendobj\n"
     "3 0 obj\n<< /Type /Page /Parent 2 0 R /MediaBox [0 0 300 160]"
     " /Resources << /Font << /F1 4 0 R >> >> /Contents 5 0 R >>\nendobj\n"
     "4 0 obj\n<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>\nendobj\n"
     "5 0 obj\n<< /Length 61 >>\nstream\n"
     "BT /F1 18 Tf 30 100 Td (SecurityOps PDF import fixture) Tj ET\n"
     "endstream\nendobj\n"
     "xref\n0 6\n0000000000 65535 f \n0000000009 00000 n \n"
     "0000000058 00000 n \n0000000115 00000 n \n0000000241 00000 n \n"
     "0000000311 00000 n \n"
     "trailer\n<< /Size 6 /Root 1 0 R >>\nstartxref\n422\n%%EOF\n")))

(define-public pdfcraft
  (package
    (name "pdfcraft")
    (version "0.23.2")
    (source
     (origin
       (method url-fetch)
       (uri (string-append
             "https://github.com/storytold/pdfcraft/releases/download/v"
             version "/pdfcraft-" version "-linux-x86_64.tar.gz"))
       (sha256
        (base32 "0zl5lj75fxnah0zfza797h3adw95pd2qscii8nn5194wpm2msa42"))))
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
      (list "source-docs"
            (origin
              (method url-fetch)
              (uri (string-append
                    "https://github.com/storytold/pdfcraft/archive/refs/tags/"
                    "v" version ".tar.gz"))
              (sha256
               (base32 "0hbm81r1r1dr0cli675qi5dpd8qax0ys0adpkkh2zpi9acpzxpfj"))))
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
                    pdfcraft-egui-commit))
              (file-name (string-append "pdfcraft-egui-" pdfcraft-egui-commit
                                        ".tar.gz"))
              (sha256
               (base32 "0632d7x2zkad5ks4w1wdbd8bdz0lc9r8gm1n3zbcd7svva560sq6"))))))
    (arguments
     (list
      #:install-plan
      #~'(("bin/" "libexec/pdfcraft/")
          ("share/" "share/"))
      #:phases
      #~(modify-phases %standard-phases
          (delete 'strip)
          (delete 'validate-runpath)
          (add-after 'install 'install-source-notices
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output "/share/doc/pdfcraft"))
                    (source-docs (assoc-ref inputs "source-docs"))
                    (prefix (string-append "pdfcraft-" #$version "/")))
                (unless source-docs
                  (error "fixed PdfCraft source archive missing"))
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
                              "assets/fonts/OFL-DancingScript.txt"
                              "assets/fonts/OFL-Inter.txt"
                              "assets/fonts/OFL-JetBrainsMono.txt"
                              "assets/icons/LICENSE-lucide.txt"
                              "assets/icons/LICENSE-freehand-highlighter.txt"
                              "assets/app-icon/LICENSE.txt"
                              "assets/app-icon/LICENSE-document.txt")))
                (invoke "tar" "-xzf" source-docs "-C" doc
                        "--strip-components=4"
                        (string-append prefix "licenses/pdf-backend/"
                                       "hayro-interpret/assets/LICENSE_FOXIT")))))
          (add-after 'install-source-notices 'install-chromium-notice
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output
                                        "/share/doc/pdfcraft/accesskit"))
                    (notice (assoc-ref inputs "accesskit-chromium-notice")))
                (unless notice
                  (error "fixed AccessKit Chromium notice missing"))
                (mkdir-p doc)
                (copy-file notice (string-append doc "/LICENSE.chromium")))))
          (add-after 'install-chromium-notice 'install-font-notices
            (lambda* (#:key inputs #:allow-other-keys)
              (use-modules (guix build utils))
              (let ((doc (string-append #$output
                                        "/share/doc/pdfcraft/crates/"
                                        "epaint_default_fonts-0.37.0"))
                    (fonts (assoc-ref inputs "egui-font-notices"))
                    (prefix (string-append "egui-" #$pdfcraft-egui-commit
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
                                             "ai.storyteller.pdfcraft.desktop")))
                (mkdir-p bin)
                (for-each
                 (lambda (name)
                   (let ((launcher (string-append bin "/" name))
                         (original (string-append out "/libexec/pdfcraft/" name)))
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
                 '("pdfcraft" "pdfcraft-cli"))
                (substitute* desktop
                  (("^Exec=pdfcraft %U$")
                   (string-append "Exec=" bin "/pdfcraft %U"))
                  (("^TryExec=pdfcraft$")
                   (string-append "TryExec=" bin "/pdfcraft"))))))
          (add-after 'create-launchers 'smoke-versions
            (lambda _
              (invoke (string-append #$output "/bin/pdfcraft") "--version")
              (invoke (string-append #$output "/bin/pdfcraft-cli")
                      "--version")))
          (add-after 'smoke-versions 'check-pdf-import
            (lambda _
              (use-modules (ice-9 popen) (ice-9 textual-ports) (srfi srfi-13))
              (let ((cli (string-append #$output "/bin/pdfcraft-cli"))
                    (fixture "Import sample.pdf")
                    (image "pdfcraft-preview.png"))
                (copy-file #$pdfcraft-import-fixture fixture)
                (let* ((port (open-pipe* OPEN_READ cli "text" fixture))
                       (text (get-string-all port))
                       (status (close-pipe port)))
                  (unless (and (zero? status) (string? text)
                               (string-contains text "SecurityOps PDF import fixture"))
                    (error "PdfCraft could not extract the reference text")))
                (invoke cli "render" fixture "--page" "1" "--out" image)
                (unless (> (stat:size (stat image)) 1024)
                  (error "PdfCraft produced an empty preview"))))))))
    (supported-systems '("x86_64-linux"))
    (synopsis "PdfCraft PDF editor")
    (description
     "Official PdfCraft Linux binaries, repacked without modification
and installed with the upstream source and third-party license notices.  The
application source is MIT or Apache-2.0; ArtCraft brand assets use separate
non-free terms.")
    (home-page "https://github.com/storytold/pdfcraft")
    (license artcraft-license)))
