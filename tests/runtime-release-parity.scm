;;; SPDX-License-Identifier: GPL-3.0-or-later
;;; Run: guix repl -L . tests/runtime-release-parity.scm
(define-module (tests runtime-release-parity))
(use-modules (guix packages) (srfi srfi-64)
             ((securityops packages security) #:prefix security:)
             ((securityops packages monitoring) #:prefix monitoring:)
             ((securityops packages terminals) #:prefix terminals:))
(define (run-tests)
(test-begin "runtime-release-parity")
(test-equal "age stable" "1.4.0" (package-version security:age))
(test-equal "sdb stable" "2.6.4" (package-version security:sdb))
(test-equal "Glances stable" "5.0.0.1" (package-version monitoring:glances))
(test-equal "Kitty stable" "0.51.1" (package-version terminals:kitty))
(test-assert "Glances declares its requests dependency"
  (lookup-package-propagated-input monitoring:glances "python-requests"))
(test-equal "Kitty uses the regexp2 v2 module" "2.13.0"
  (package-version (lookup-package-native-input terminals:kitty "go-github-com-dlclark-regexp2-v2")))
(test-assert "Kitty does not retain the incompatible regexp2 v1 module"
  (not (lookup-package-native-input terminals:kitty "go-github-com-dlclark-regexp2")))
(let ((runner (test-runner-current)))
  (test-end "runtime-release-parity")
  (exit (if (zero? (test-runner-fail-count runner)) 0 1)))
)
(when (string=? (basename (car (command-line))) "runtime-release-parity.scm")
  (run-tests))
