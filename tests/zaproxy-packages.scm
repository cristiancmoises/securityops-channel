;;; SPDX-License-Identifier: GPL-3.0-or-later
;;; Run: guix repl -L . tests/zaproxy-packages.scm
(define-module (tests zaproxy-packages))
(use-modules (guix packages) (ice-9 match) (srfi srfi-1) (srfi srfi-64))

(define (run-tests)
  (define iface (resolve-interface '(securityops packages zaproxy)))
  (define pkg (false-if-exception (module-ref iface 'zaproxy)))
  (test-begin "zaproxy-packages")
  (test-assert "ZAP is discoverable as a channel package" (package? pkg))
  (test-assert "private OpenJDK runtime helper is not publicly exported"
    (not (module-variable iface 'openjdk21-zap-runtime)))
  (when (package? pkg)
    (test-equal "ZAP release version" "2.17.1" (package-version pkg))
    (let ((jdk (match (assoc "openjdk" (package-inputs pkg))
                 ((_ (? package? p) "jdk") p)
                 (_ #f))))
      (test-assert "ZAP pins an OpenJDK jdk runtime output" (package? jdk))
      (when (package? jdk)
        (test-equal "ZAP runs on OpenJDK 21.0.13.1"
          "21.0.13.1"
          (package-version jdk))
        (test-assert "ZAP uses the channel's public openjdk21-latest"
          (eq? jdk (module-ref (resolve-interface '(securityops packages java))
                               'openjdk21-latest)))
        (test-assert "OpenJDK runtime uses pinned jdk-21.0.13.1+2 commit"
          (string-contains
           (origin-uri (package-source jdk))
           "7a7090bd432d6e8b4e6106593957513a84e7add4")))))
  (let ((runner (test-runner-current)))
    (test-end "zaproxy-packages")
    (exit (if (zero? (test-runner-fail-count runner)) 0 1))))

(when (string=? (basename (car (command-line))) "zaproxy-packages.scm")
  (run-tests))
