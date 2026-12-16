;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (securityops packages tailscale)
  #:use-module (guix base16)
  #:use-module (guix download)
  #:use-module (guix gexp)
  #:use-module (guix packages)
  #:use-module (guix build-system gnu)
  #:use-module (gnu packages golang)
  #:use-module ((securityops packages zupt) #:select (zupt))
  #:use-module ((guix licenses) #:prefix license:))

;; Source commit 495fc46e0376ace00c2c941cafd9d43a7be01e73, authentic
;; module checksums verified before vendoring with Go 1.27.4.
(define vendor-archives
  (list
    (local-file "sources/tailscale-1.106.4-vendor-001.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-002.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-003.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-004.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-005.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-006.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-007.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-008.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-009.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-010.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-011.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-012.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-013.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-014.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-015.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-016.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-017.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-018.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-019.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-020.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-021.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-022.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-023.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-024.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-025.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-026.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-027.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-028.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-029.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-030.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-031.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-032.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-033.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-034.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-035.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-036.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-037.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-038.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-039.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-040.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-041.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-042.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-043.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-044.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-045.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-046.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-047.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-048.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-049.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-050.zupt")
    (local-file "sources/tailscale-1.106.4-vendor-051.zupt")))

(define vendor-checksum
  (local-file "sources/tailscale-1.106.4-vendor.sha256"))

(define vendor-provenance
  (local-file "sources/tailscale-1.106.4-vendor.provenance"))

(define go-1.27.4
  (package
  (inherit go-1.27)
  (version "1.27.4")
  (source
   (origin
     (inherit (package-source go-1.27))
     (method url-fetch)
     (file-name "go1.27.4.src.tar.gz")
     (uri "https://go.dev/dl/go1.27.4.src.tar.gz")
     (sha256
      (base16-string->bytevector
       "73cfb8571aec0c01177687db87163d46aa20e9779672772891aa17654d9a6099"))))))

(define-public tailscale
  (package
  (name "tailscale")
  (version "1.106.4")
  (source
   (origin
     (method url-fetch)
     (uri (string-append
           "https://codeload.github.com/tailscale/tailscale/tar.gz/"
           "495fc46e0376ace00c2c941cafd9d43a7be01e73"))
     (file-name "tailscale-1.106.4.tar.gz")
     (sha256
      (base16-string->bytevector
       "1fa8ebe5493d4823650d4dc504ff83d7818af7ab330130592690d28e1d17fa9c"))))
  (build-system gnu-build-system)
  (native-inputs
   (list go-1.27.4 zupt))
  (arguments
   (list
    #:strip-binaries? #f
    #:phases
    #~(modify-phases %standard-phases
        (delete 'configure)
        (add-before 'build 'unpack-vendored-modules
          (lambda _
            ;; The source subset and its original module revisions are
            ;; documented in sources/tailscale-1.106.4-vendor.provenance.
            (let* ((archives (list #$@vendor-archives))
                   (names (map strip-store-file-name archives)))
              (for-each symlink archives names)
              ;; Compare the entire index, including the order and membership.
              (apply invoke "bash" "-euc"
                     "set -o pipefail\nsha256sum -- \"$@\" | cmp - \"$0\""
                     #$vendor-checksum names)
              (for-each
               (lambda (archive)
                 (invoke "zupt" "test" archive)
                 (invoke "zupt" "extract" "-t" "2" "-o" "." archive))
               archives))
            ;; The upstream vendor snapshot has uniform modes for regular
            ;; files and directories. ZUPT materializes them with private
            ;; defaults, so restore their recorded modes before compilation.
            (invoke "find" "vendor" "-type" "f" "-exec" "chmod" "0640" "{}" "+")
            (invoke "find" "vendor" "-type" "d" "-exec" "chmod" "0750" "{}" "+")
            ;; Check the complete restored vendor tree immediately before Go
            ;; consumes it. Sort names by byte value for stable hashes.
            (invoke "bash" "-euc"
                    "set -o pipefail
export LC_ALL=C
find vendor -printf '%y %m %p %l\\0' | sort -z | sha256sum | grep -Fx '198e1ece79936e09852009d1cd06243e313f386e16f942d86d4ef253e5cfa9fe  -'
find vendor -type f -print0 | sort -z | xargs -0 -r sha256sum --zero | sha256sum | grep -Fx '2300da5e96622a6c65b41edf7811e9cd06bd8551d0b9be9dfd5fd23329d2f8b6  -'")))
        (replace 'build
          (lambda _
            (setenv "HOME" (getcwd))
            (setenv "GOENV" "off")
            (setenv "GOTOOLCHAIN" "local")
            (setenv "GOPROXY" "off")
            (setenv "GOSUMDB" "off")
            (setenv "GOWORK" "off")
            (setenv "CGO_ENABLED" "0")
            (setenv "GOMAXPROCS" "2")
            (setenv "GOCACHE" (string-append (getcwd) "/.guix-go-cache"))
            (unsetenv "TS_USE_TOOLCHAIN")
            (mkdir-p "guix-build")
            (let ((stamp "-X tailscale.com/version.shortStamp=1.106.4 -X tailscale.com/version.longStamp=1.106.4-guix.495fc46"))
              (for-each
               (lambda (name)
                 (invoke "go" "build" "-p=2" "-mod=vendor" "-trimpath"
                         "-buildvcs=false" "-ldflags" stamp
                         "-o" (string-append "guix-build/" name)
                         (string-append "./cmd/" name)))
               '("tailscale" "tailscaled")))))
        (replace 'check
          (lambda* (#:key tests? #:allow-other-keys)
            (when tests?
              (invoke "go" "test" "-p=2" "-mod=vendor" "-trimpath"
                      "./net/flowtrack" "./net/packet" "./net/tsaddr" "./types/key")
              (invoke "./guix-build/tailscale" "version")
              (invoke "./guix-build/tailscaled" "--version")
              (invoke "go" "version" "-m" "./guix-build/tailscale")
              (invoke "go" "version" "-m" "./guix-build/tailscaled"))))
        (replace 'install
          (lambda _
            (let ((bin (string-append #$output "/bin"))
                  (licenses (string-append #$output "/share/licenses/tailscale")))
              (for-each (lambda (name)
                          (install-file (string-append "guix-build/" name) bin))
                        '("tailscale" "tailscaled"))
              (install-file "LICENSE" licenses)
              (copy-file #$vendor-provenance
                         (string-append licenses "/VENDOR-PROVENANCE"))
              (copy-file #$vendor-checksum
                         (string-append licenses "/VENDOR-ARCHIVES.sha256"))
              ;; Retain each dependency's notices under its module path.
              ;; Files named license.go, licenses.go or notice.go are Go APIs.
              (invoke "bash" "-euc"
                      "find vendor -type f \\( -iname 'license*' -o -iname 'licence*' -o -iname 'copying*' -o -iname 'notice*' -o -iname 'patents*' -o -iname 'copyright*' -o -iname 'GO_LICENSE' -o -iname 'UNLICENSE' \\) ! -iname '*.go' -exec cp --parents -t \"$1\" -- '{}' +"
                      "install-notices" licenses)
              (with-directory-excursion licenses
                (invoke "bash" "-euc"
                        "set -o pipefail
export LC_ALL=C
find vendor -type f -print0 | sort -z | xargs -0 -r sha256sum --zero | sha256sum | grep -Fx '571a15e9d0c918c5aa6450a63febf92f0dbdd709e54685528f451d944f819f5e  -'"))))))))
  (home-page "https://tailscale.com/")
  (synopsis "Tools for a private WireGuard-based mesh")
  (description "Tailscale command-line client and daemon, built without installing or enabling a service.")
  (license license:bsd-3)))
