;;; SPDX-License-Identifier: GPL-3.0-only
;;; Derived from GNU/Radix, commit b442f1fb4f6d62dc9f19051be4b55b3357092e2e.
;;; https://codeberg.org/anemofilia/radix (source distributed under GPLv3).
;;; Port only the Wayland-specific XDG utility and clipboard recipes.
(define-module (securityops packages wayland-clipboard)
  #:use-module (gnu packages freedesktop)
  #:use-module (guix gexp)
  #:use-module (guix packages)
  #:use-module (guix utils)
  #:use-module ((gnu packages xdisorg) #:prefix gnu:)
  #:export (wl-clipboard-wayland xdg-utils/wayland))

(define-public xdg-utils/wayland
  (package/inherit xdg-utils
    (name "xdg-utils-wayland")
    (inputs (modify-inputs (package-inputs xdg-utils)
              (delete "xprop")
              (delete "xset")))
    (arguments
      (substitute-keyword-arguments (package-arguments xdg-utils)
        ((#:phases phases #~%standard-phases)
         #~(modify-phases #$phases
             (replace 'wrap-executables
               (lambda* (#:key inputs outputs #:allow-other-keys)
                 (let* ((dependencies
                         '("awk" "grep" "hostname" "ls" "mimeopen" "sed"))
                        (pkgs (map (lambda (cmd)
                                     (search-input-file inputs
                                                        (string-append "bin/" cmd)))
                                   dependencies))
                        (bindirs (map dirname pkgs)))
                   (with-directory-excursion (string-append #$output "/bin")
                     (for-each (cute wrap-program <>
                                     `("PATH" ":" prefix ,bindirs))
                               (find-files "."))))))))))))

(define-public wl-clipboard-wayland
  ((package-input-rewriting `((,xdg-utils . ,xdg-utils/wayland)))
   gnu:wl-clipboard))
