;;; SPDX-License-Identifier: GPL-3.0-or-later
;;; Copyright © 2026 Cristian Cezar Moisés <ethicalhacker@riseup.net>

;;; ZAP (Zed Attack Proxy), repackaged from the official Linux release.
;;; The unmodified release tree lives under share/zaproxy and is started by
;;; upstream's zap.sh with OpenJDK 21.  Add-ons that ZAP installs or updates
;;; at run time go to ~/.ZAP, because the store copy is read-only.
(define-module (securityops packages zaproxy)
  #:use-module (guix packages)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (guix download)
  #:use-module (guix gexp)
  #:use-module (guix build-system copy)
  #:use-module (gnu packages base)
  #:use-module (gnu packages bash)
  #:use-module (gnu packages gawk)
  #:use-module ((securityops packages java) #:select (openjdk21-latest)))

(define-public zaproxy
  (package
    (name "zaproxy")
    (version "2.17.1")
    (source
     (origin
       (method url-fetch)
       (uri (string-append
             "https://github.com/zaproxy/zaproxy/releases/download/v" version
             "/ZAP_" version "_Linux.tar.gz"))
       (sha256
        (base32 "0n2an877pi0gmz7c0r8la6nzprplycyyi5282pbnw6i99i1gabj2"))))
    (build-system copy-build-system)
    (inputs (list bash
                  coreutils
                  findutils
                  gawk
                  grep
                  sed
                  `(,openjdk21-latest "jdk")))
    (arguments
     (list
      #:install-plan
      #~'(("." "share/zaproxy"))
      #:phases
      #~(modify-phases %standard-phases
          (delete 'strip)
          (delete 'validate-runpath)
          (add-after 'install 'create-launchers
            (lambda* (#:key inputs #:allow-other-keys)
              (let* ((share (string-append #$output "/share/zaproxy"))
                     (script (string-append share "/zap.sh"))
                     (bin (string-append #$output "/bin"))
                     (bash (search-input-file inputs "/bin/bash"))
                     (java-bin (dirname (search-input-file inputs "/bin/java")))
                     (java-home (dirname java-bin))
                     (path (string-join (cons java-bin
                                              (map (lambda (command)
                                                     (dirname (search-input-file
                                                               inputs
                                                               (string-append
                                                                "/bin/"
                                                                command))))
                                                   '("uname" "awk" "sed"
                                                     "grep" "find"))) ":")))
                (patch-shebang script
                               (list (dirname bash)))
                (mkdir-p bin)
                ;; ZAP copies its default configuration files from the
                ;; install directory and must then update them, but store files
                ;; are read-only.  Point -installdir at a per-user directory
                ;; linking the release, with writable copies of xml/.
                (call-with-output-file (string-append bin "/zaproxy")
                  (lambda (port)
                    (format port
                     "#!~a
export JAVA_HOME=~a
export PATH=~a${PATH:+:$PATH}
release=~a
dir=
install=
previous=
for argument in \"$@\"; do
  case $previous in
    -dir) dir=$argument ;;
    -installdir) install=$argument ;;
  esac
  previous=$argument
done
if [ -z \"$dir\" ]; then
  dir=\"${HOME:?HOME is not set}/.ZAP\"
  set -- -dir \"$dir\" \"$@\"
fi
if [ -z \"$install\" ]; then
  install=\"${XDG_CACHE_HOME:-$HOME/.cache}/zaproxy/~a\"
  if [ ! -e \"$install/.complete\" ]; then
    rm -rf \"$install\"
    mkdir -p \"$install/xml\" || exit 1
    for entry in \"$release\"/* \"$release\"/.[!.]*; do
      [ -e \"$entry\" ] || continue
      case ${entry##*/} in
        xml) ;;
        *) ln -s \"$entry\" \"$install/${entry##*/}\" ;;
      esac
    done
    cp -R \"$release\"/xml/. \"$install/xml/\" &&
      chmod -R u+w \"$install/xml\" &&
      touch \"$install/.complete\" || exit 1
  fi
  set -- -installdir \"$install\" \"$@\"
fi
mkdir -p \"$dir\"
find \"$dir\" -xdev -user \"$(id -u)\" ! -perm -u+w -exec chmod u+w {} + 2>/dev/null
exec ~a \"$@\"
"
                     bash
                     java-home
                     path
                     share
                     (basename #$output)
                     script)))
                (chmod (string-append bin "/zaproxy") #o755)
                (symlink "zaproxy"
                         (string-append bin "/zap")))))
          (add-after 'create-launchers 'install-desktop-entry
            (lambda _
              (let ((applications (string-append #$output
                                                 "/share/applications"))
                    (pixmaps (string-append #$output "/share/pixmaps")))
                (mkdir-p applications)
                (mkdir-p pixmaps)
                (symlink (string-append #$output "/share/zaproxy/zap.ico")
                         (string-append pixmaps "/zaproxy.ico"))
                (call-with-output-file (string-append applications
                                                      "/zaproxy.desktop")
                  (lambda (port)
                    (format port "[Desktop Entry]
Type=Application
Name=ZAP
GenericName=Web application security scanner
Comment=Zed Attack Proxy by Checkmarx
Exec=~a/bin/zaproxy %U
Icon=~a/share/pixmaps/zaproxy.ico
Terminal=false
Categories=Development;Security;Network;
StartupWMClass=org-zaproxy-zap-ZAP
"
                            #$output
                            #$output)))))))))
    (supported-systems '("x86_64-linux" "aarch64-linux"))
    (home-page "https://www.zaproxy.org/")
    (synopsis "Web application security scanner and intercepting proxy")
    (description
     "ZAP (Zed Attack Proxy) finds security vulnerabilities in web
applications.  It works as an intercepting proxy between the browser and the
application, and provides automated and passive scanners, a spider, fuzzing,
a scripting console and an add-on marketplace.  This package installs the
official upstream release, which bundles its Java libraries, and runs it with
OpenJDK 21.")
    ;; ZAP itself is Apache 2.0; the bundled libraries' licenses are under
    ;; share/zaproxy/license.
    (license license:asl2.0)))
