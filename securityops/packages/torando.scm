;;; SPDX-License-Identifier: GPL-3.0-or-later
;;; Copyright © 2026 Cristian Cezar Moisés <ethicalhacker@riseup.net>

(define-module (securityops packages torando)
  #:use-module (guix packages)
  #:use-module (guix gexp)
  #:use-module (guix build-system copy)
  #:use-module (gnu packages bash)
  #:use-module (gnu packages base)
  #:use-module (gnu packages linux)
  #:use-module (securityops packages zupt)
  #:use-module ((guix licenses) #:prefix license:))

(define-public torando
  (package
    (name "torando")
    (version "2.0.2")
    (source (local-file "sources/torando-2.0.2-source.zupt"))
    (build-system copy-build-system)
    (inputs
     (list bash-minimal coreutils iptables procps util-linux))
    (native-inputs (list zupt coreutils))
    (arguments
     (list
      #:install-plan
      #~'(("torando.sh" "lib/torando/torando.sh")
          ("toroff.sh" "lib/torando/toroff.sh")
          ("lib/torando.sh" "lib/torando/lib/torando.sh")
          ("README.md" "share/doc/torando/README.md")
          ("LEIA-ME.md" "share/doc/torando/LEIA-ME.md")
          ("SECURITY.md" "share/doc/torando/SECURITY.md")
          ("LICENSE" "share/doc/torando/LICENSE"))
      #:phases
      #~(modify-phases %standard-phases
          (replace 'unpack
            (lambda* (#:key source #:allow-other-keys)
              (let ((checksum-file "torando-source.sha256"))
                (call-with-output-file checksum-file
                  (lambda (port)
                    (format port
                            "dee28ba381522c3f8438919edd2b980d5a47077a7cf0bb70b33676080f3dc69b  ~a\n"
                            source)))
                (invoke #+(file-append coreutils "/bin/sha256sum")
                        "--check" "--status" checksum-file)
                (invoke #+(file-append zupt "/bin/zupt") "test" source)
                (mkdir "source")
                (invoke #+(file-append zupt "/bin/zupt") "extract" "-o" "source" source)
                (unless (and (file-exists? "source/torando-2.0.2/torando.sh")
                             (file-exists? "source/torando-2.0.2/toroff.sh")
                             (file-exists? "source/torando-2.0.2/lib/torando.sh"))
                  (error "unexpected Torando ZUPT archive root"))
                (chdir "source/torando-2.0.2"))))
          (delete 'strip)
          (delete 'validate-runpath)
          (add-after 'install 'install-command-shims
            (lambda* (#:key inputs outputs #:allow-other-keys)
              (let* ((out (assoc-ref outputs "out"))
                     (bash (assoc-ref inputs "bash-minimal"))
                     (coreutils (assoc-ref inputs "coreutils"))
                     (iptables (assoc-ref inputs "iptables"))
                     (procps (assoc-ref inputs "procps"))
                     (util-linux (assoc-ref inputs "util-linux"))
                     (path (string-join
                            (list (string-append bash "/bin")
                                  (string-append coreutils "/bin")
                                  (string-append iptables "/bin")
                                  (string-append iptables "/sbin")
                                  (string-append procps "/bin")
                                  (string-append procps "/sbin")
                                  (string-append util-linux "/bin")
                                  (string-append util-linux "/sbin")
                                  "${PATH}")
                            ":")))
                (define (write-shim name script)
                  (let ((file (string-append out "/bin/" name)))
                    (mkdir-p (dirname file))
                    (call-with-output-file file
                      (lambda (port)
                        (format port
                                "#!~a/bin/bash\nexport PATH=\"~a\"\nexec ~a/bin/bash ~a/lib/torando/~a \"$@\"\n"
                                bash path bash out script)))
                    (chmod file #o755)))
                (write-shim "torando" "torando.sh")
                (write-shim "toroff" "toroff.sh")))))))
    (synopsis "Route one Linux user's traffic through Tor")
    (description
     "Torando routes one selected Linux user's IPv4 TCP and DNS traffic through
Tor and blocks other non-loopback IPv4 and non-loopback IPv6 traffic for that
user.  The package installs the upstream torando and toroff scripts plus
command shims with Bash, iptables, ip6tables, flock, and pgrep pinned through
Guix inputs.  Invoke the commands through sudo; Torando does not start Tor or
modify its configuration.")
    (home-page "https://codeberg.org/berkeley/torando")
    (license license:gpl3+)))
