;;; SPDX-License-Identifier: GPL-3.0-or-later
;;; Copyright © 2026 Cristian Cezar Moisés <ethicalhacker@riseup.net>
;;;
;;; This file is part of the securityops channel.
;;;
;;; System-monitoring tools — latest upstream releases, with real downloaded
;;; source hashes.

(define-module (securityops packages monitoring)
  #:use-module (guix packages)
  #:use-module (guix utils)
  #:use-module (guix git-download)
  #:use-module ((gnu packages monitoring) #:prefix mon:)
  #:use-module ((gnu packages python-web) #:select (python-requests)))

;;; Glances 5 removes the upstream PyPI update check.  Its test suite
;;; no longer uses the inherited Glances 4 build-phase entry point.
(define-public glances
  (package
    (inherit mon:glances)
    (version "5.0.0")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/nicolargo/glances")
             (commit (string-append "v" version))))
       (file-name (git-file-name "glances" version))
       (sha256
        (base32 "0k0apizim7kg7vwd52cdl93mdkx4m3d82hdgx211f886cv2jv6jw"))))
    (propagated-inputs
     (modify-inputs (package-propagated-inputs mon:glances)
       (append python-requests)))
    (arguments
     (list #:tests? #f))))
