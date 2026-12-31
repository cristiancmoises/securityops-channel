;;; Copyright © 2026 Cristian Cezar Moisés
;;; SPDX-License-Identifier: AGPL-3.0-or-later

(define-module (securityops packages guix-install)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix gexp)
  #:use-module (guix build-system gnu)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (gnu packages base)
  #:use-module (gnu packages bash)
  #:use-module (gnu packages disk)
  #:use-module (gnu packages freedesktop)
  #:use-module (gnu packages guile)
  #:use-module (gnu packages linux)
  #:use-module (gnu packages package-management)
  #:use-module (gnu packages python)
  #:use-module (gnu packages tls)
  #:use-module (gnu packages xorg))

(define-public guix-install
  (package
    (name "guix-install")
    (version "0.5.7")
    (source
     (origin
       (method url-fetch)
       (uri "https://codeload.github.com/cristiancmoises/guix-install/tar.gz/fc95fb95b55aa1a254a14bbefc4766ad9781deb6")
       (file-name (string-append name "-" version ".tar.gz"))
       (sha256 (base32 "1iyag776mxy6xjdwdakix5mz55zksp7aavpy5m1v8zajixfi2061"))))
    (build-system gnu-build-system)
    (arguments
     (list
      #:phases
      #~(let ()
          (use-modules (srfi srfi-1) (srfi srfi-13))
          (define (tk-paths inputs)
            (let* ((modules (filter (lambda (file)
                                      (string-suffix? "/tkinter/__init__.py" file))
                                    (find-files (assoc-ref inputs "python") "^__init__\\.py$")))
                   (extensions (find-files (assoc-ref inputs "python-tk") "^_tkinter.*\\.so$")))
              (unless (and (= 1 (length modules)) (= 1 (length extensions)))
                (error "Native Tk module or extension is missing or ambiguous"))
              (delete-duplicates
               (list (dirname (dirname (car modules))) (dirname (car extensions))))))
          (modify-phases %standard-phases
            (delete 'bootstrap)
            (delete 'patch-source-shebangs)
            (delete 'patch-generated-file-shebangs)
            (replace 'configure
              (lambda* (#:key inputs #:allow-other-keys)
                (let ((paths (string-join (tk-paths inputs) ":")))
                  (setenv "GUIX_PYTHONPATH" paths)
                  (setenv "PYTHONPATH" (string-append (getcwd) ":" paths)))
                (setenv "PYTHONDONTWRITEBYTECODE" "1")
                (setenv "PYTHONNOUSERSITE" "1")
                (setenv "TZDIR" #$(file-append tzdata "/share/zoneinfo"))))
            (delete 'build)
            (replace 'check
              (lambda* (#:key tests? #:allow-other-keys)
                (when tests?
                  (invoke "xvfb-run" "-a" #$(file-append python "/bin/python3")
                          "-B" "-m" "unittest" "discover" "-s" "tests" "-p" "test_*.py")
                  (invoke "xvfb-run" "-a" #$(file-append python "/bin/python3")
                          "-B" "tests/gui_runtime.py"))))
            (replace 'install
              (lambda* (#:key inputs #:allow-other-keys)
                (let* ((app (string-append #$output "/share/guix-install"))
                       (bin (string-append #$output "/bin"))
                       (program (string-append bin "/guix-install"))
                       (doc (string-append #$output "/share/doc/guix-install")))
                  (mkdir-p app) (mkdir-p bin)
                  (for-each (lambda (directory)
                              (copy-recursively directory (string-append app "/" directory)))
                            '("guix_installer" "assets" "vendor"))
                  (copy-file "run.py" (string-append app "/run.py"))
                  (for-each (lambda (file) (install-file file doc))
                            '("README.md" "README.pt-BR.md" "LICENSE" "COPYING"
                              "LICENSE-AGPL-3.0" "SECURITY.md" "CHANGELOG.md"))
                  (install-file "packaging/linux/guix-install.desktop"
                                (string-append #$output "/share/applications"))
                  (install-file "assets/guix-logo.png" (string-append #$output "/share/pixmaps"))
                  (call-with-output-file program
                    (lambda (port)
                      (format port "#!~a~%exec ~a ~s \"$@\"~%"
                              #$(file-append bash-minimal "/bin/bash")
                              #$(file-append python "/bin/python3")
                              (string-append app "/run.py"))))
                  (chmod program #o555)
                  (wrap-program program
                    #:sh #$(file-append bash-minimal "/bin/bash")
                    `("GUIX_PYTHONPATH" = ,(tk-paths inputs))
                    `("PYTHONPATH" = ,(tk-paths inputs))
                    '("PYTHONNOUSERSITE" = ("1"))
                    '("PYTHONDONTWRITEBYTECODE" = ("1"))
                    `("TZDIR" = (#$(file-append tzdata "/share/zoneinfo")))
                    `("PATH" prefix
                      (#$(file-append bash-minimal "/bin")
                       #$(file-append coreutils "/bin")
                       #$(file-append util-linux "/bin") #$(file-append util-linux "/sbin")
                       #$(file-append parted "/sbin") #$(file-append dosfstools "/sbin")
                       #$(file-append e2fsprogs "/sbin") #$(file-append eudev "/bin")
                       #$(file-append openssl "/bin") #$(file-append guix "/bin")
                       #$(file-append guile-3.0 "/bin") #$(file-append sed "/bin")))))))
            (add-after 'install 'check-installed-interfaces
              (lambda _
                (invoke (string-append #$output "/bin/guix-install") "--version")
                (invoke (string-append #$output "/bin/guix-install") "--help")))))))
    (inputs
     `(("python" ,python) ("python-tk" ,python "tk")
       ("bash" ,bash-minimal) ("coreutils" ,coreutils) ("util-linux" ,util-linux)
       ("parted" ,parted) ("dosfstools" ,dosfstools) ("e2fsprogs" ,e2fsprogs)
       ("eudev" ,eudev) ("openssl" ,openssl) ("guix" ,guix) ("guile" ,guile-3.0)
       ("sed" ,sed) ("tzdata" ,tzdata)))
    (native-inputs (list xvfb-run))
    (supported-systems (list "x86_64-linux"))
    (home-page "https://github.com/cristiancmoises/guix-install")
    (synopsis "Native graphical and terminal GNU Guix installer")
    (description "Guix Install provides a graphical Tk interface, terminal wizard,
read-only planning, authenticated channels and guarded interactive GNU Guix
installation.  Optional distribution-specific integration modules require a
matching Security Ops release provider and are not activated by default.")
    (license (list license:gpl3+ license:agpl3+ license:cc-by-sa4.0))))
