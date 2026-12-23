;;; SPDX-License-Identifier: GPL-3.0-or-later
;;; Run: guix repl -L . tests/proxychains-release.scm
(define-module (tests proxychains-release))
(use-modules (guix packages) (guix git-download) (guix base32) (srfi srfi-64)
             ((securityops packages security) #:prefix s:))
(define (run-tests)
  (test-begin "proxychains-release")
(test-equal "stable package version" "4.18"
  (package-version s:proxychains-ng))
(test-equal "pinned upstream commit" "0d8f57e7d8c007804d6dff085a88d8eff5aad2ca"
  (git-reference-commit (origin-uri (package-source s:proxychains-ng))))
(test-equal "fixed source digest"
  "16m3znqc7q8zsxrfrgv3nndqm3qfxgvbkxqqgasja1sjxhmcjpyy"
  (bytevector->nix-base32-string (content-hash-value (origin-hash (package-source s:proxychains-ng)))))
(let ((runner (test-runner-current)))
  (test-end "proxychains-release")
  (exit (if (zero? (test-runner-fail-count runner)) 0 1))))

(when (string=? (basename (car (command-line))) "proxychains-release.scm")
  (run-tests))
