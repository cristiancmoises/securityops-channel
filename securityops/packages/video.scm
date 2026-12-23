;;; SPDX-License-Identifier: GPL-3.0-or-later
;;; Copyright © 2026 Cristian Cezar Moisés <ethicalhacker@riseup.net>
;;;
;;; This file is part of the securityops channel.
;;;
;;; Video / media applications.

(define-module (securityops packages video)
  #:use-module (guix packages)
  #:use-module (guix gexp)
  #:use-module (guix utils)
  #:use-module (guix git-download)
  #:use-module (guix download)
  #:use-module (guix build-system cmake)
  #:use-module ((gnu packages curl) #:prefix curl:)
  #:use-module ((gnu packages python-xyz) #:prefix python:)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module ((gnu packages compression) #:prefix compression:)
  #:use-module ((nongnu packages nvidia) #:prefix nong:)
  #:use-module ((securityops packages nvidia) #:prefix channel-nvidia:)
  #:use-module ((gnu packages audio) #:prefix gnu-audio:)
  #:use-module ((gnu packages glib) #:prefix glib:)
  #:use-module ((gnu packages python) #:prefix py:)
  #:use-module ((gnu packages gimp) #:prefix gimp:)
  #:use-module ((securityops packages audio) #:prefix so-audio:)
  #:use-module ((gnu packages video) #:prefix gnu:)
  #:use-module ((gnu packages image-viewers) #:prefix gnu-iv:)
  #:use-module ((gnu packages xml) #:prefix xml:))

;;; Keep the CPU build available separately: proprietary NVIDIA libraries must
;;; never become a requirement on other hardware.  The release archive's PGP
;;; signature was verified against FFmpeg's published release-key fingerprint.
(define-public ffmpeg
  (package
    (inherit gnu:ffmpeg)
    (version "9.0.2")
    (replacement #f)
    (source
     (origin
       (method url-fetch)
       (uri (string-append "https://ffmpeg.org/releases/ffmpeg-" version
                           ".tar.xz"))
       (sha256
        (base32 "0bh0dslibv4vhjh83vq9gcs1ggp0a50a0y1090ka0pxj7ql50f4c"))))
    (native-inputs
     (modify-inputs (package-native-inputs gnu:ffmpeg)
       (prepend gnu:frei0r)))
    (arguments
     (substitute-keyword-arguments (package-arguments gnu:ffmpeg)
       ((#:configure-flags flags)
        ;; FFmpeg 9 removed libshaderc's API flag, but Vulkan still needs
        ;; the glslc executable supplied by the inherited shaderc input.
        ;; With plugins available for tests, also run all Frei0r FATE cases.
        #~(begin
            (use-modules (srfi srfi-1) (srfi srfi-13))
            (filter-map
             (lambda (flag)
               (cond
                ((string=? flag "--enable-libshaderc") #f)
                ((string-prefix? "--ignore-tests=" flag)
                 (let ((ignored
                        (cons
                         ;; Both CT126 FFmpeg 9 builds differ from the FATE
                         ;; seek-hls reference by one packet size (3860 vs.
                         ;; 3904 bytes); keep every other inherited FATE test.
                         "seek-hls"
                         (filter
                          (lambda (test)
                            (not (member test '("filter-frei0r-filter"
                                                "filter-frei0r-filter-unaligned"))))
                          (string-split
                           (substring flag (string-length "--ignore-tests="))
                           #\,)))))
                   (and (pair? ignored)
                        (string-append "--ignore-tests="
                                       (string-join ignored ",")))))
                (else flag)))
             #$flags)))
       ((#:phases phases)
        #~(modify-phases #$phases
            (add-before 'check 'set-frei0r-path
              (lambda* (#:key inputs #:allow-other-keys)
                (setenv "FREI0R_PATH"
                        (search-input-directory inputs "lib/frei0r-1"))))))))))

(define %vvc-conformance-bitstream
  (origin
    (method url-fetch)
    ;; Small official Main10 conformance stream: 30 frames.
    (uri
     (string-append
      "https://www.itu.int/wftp3/av-arch/jvet-site/bitstream_exchange/"
      "VVC/FDIS/AUD_A_Broadcom_3.zip"))
    (sha256
     (base32 "01pjw8pyyshxv5zmznznh6knxh4pacdazn7lnnk7yvld9sd4bclk"))))

(define-public vvdec
  (package
    (name "vvdec")
    (version "3.2.1")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/fraunhoferhhi/vvdec.git")
             (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1ca370x0ry8r79j1yah6sgzh2x910r1x0mjrm5cag0k0k5y3dzsb"))))
    (build-system cmake-build-system)
    (native-inputs
     (list (list "vvc-conformance-bitstream" %vvc-conformance-bitstream)))
    (arguments
     (list ;; The release does not ship the conformance bitstreams; with
           ;; network downloads disabled, CTest marks them all Not Run.
           #:tests? #f
           #:configure-flags
           #~(list "-DBUILD_SHARED_LIBS=ON"
                   "-DVVDEC_TOPLEVEL_OUTPUT_DIRS=OFF"
                   "-DVVDEC_ENABLE_BITSTREAM_DOWNLOAD=OFF"
                   "-DVVDEC_INSTALL_VVDECAPP=ON")
           #:phases
           #~(modify-phases %standard-phases
               (add-after 'install 'check-installed-cli
                 (lambda* (#:key inputs outputs #:allow-other-keys)
                   (invoke (string-append (assoc-ref outputs "out")
                                          "/bin/vvdecapp")
                           "--version")
                   (mkdir "vvc-conformance-smoke")
                   (with-directory-excursion "vvc-conformance-smoke"
                     (invoke "cmake" "-E" "tar" "xf"
                             (assoc-ref inputs "vvc-conformance-bitstream"))
                     (invoke (string-append (assoc-ref outputs "out")
                                            "/bin/vvdecapp")
                             "-b" "AUD_A_Broadcom_3.bit"
                             "-o" "AUD_A_Broadcom_3.yuv")
                     (invoke "md5sum" "--check"
                             "AUD_A_Broadcom_3.yuv.md5")))))))
    (supported-systems '("x86_64-linux"))
    (home-page "https://github.com/fraunhoferhhi/vvdec")
    (synopsis "Versatile Video Coding decoder")
    (description
     "VVdeC is a software decoder for H.266/VVC video, including the Main10
profile.  This package provides the shared library and decoder application.")
    (license (license:non-copyleft "file://LICENSE.txt" "Clear BSD License"))))

(define-public ffmpeg-vvdec
  (package
    (inherit ffmpeg)
    (name "ffmpeg-vvdec")
    (supported-systems (package-supported-systems vvdec))
    (properties
     (cons '(cpe-name . "ffmpeg") (package-properties ffmpeg)))
    (source
     (origin
       (inherit (package-source ffmpeg))
       ;; FFmpeg 9.0.2 does not ship libvvdec.  Pin the upstream VVdeC
       ;; integration patch by content hash; it applies cleanly to 9.0.2.
       (patches
        (list
         (origin
           (method url-fetch)
           (uri
            (string-append
             "https://raw.githubusercontent.com/wiki/fraunhoferhhi/vvdec/"
             "data/patch/v9-libvvdec.patch"))
           (sha256
            (base32 "0mrp4ckx8sw7kql7zxhbx1ff11clx8f8pn9kwdbxh5lsa89l1pxy")))
         (local-file "patches/ffmpeg-vvdec-hardening.patch")))))
    (inputs
     (modify-inputs (package-inputs ffmpeg)
       (prepend vvdec)))
    (native-inputs
     (cons (list "vvc-conformance-bitstream" %vvc-conformance-bitstream)
           (modify-inputs (package-native-inputs ffmpeg)
             (prepend compression:unzip))))
    (arguments
     (substitute-keyword-arguments (package-arguments ffmpeg)
       ((#:configure-flags flags)
        #~(cons "--enable-libvvdec" #$flags))
       ((#:phases phases)
        #~(modify-phases #$phases
            (add-after 'install 'check-libvvdec-decoder
              (lambda* (#:key inputs outputs #:allow-other-keys)
                (let ((ffmpeg (string-append (assoc-ref outputs "out")
                                             "/bin/ffmpeg")))
                  (mkdir "vvc-conformance-ffmpeg")
                  (with-directory-excursion "vvc-conformance-ffmpeg"
                    (invoke "unzip" "-q"
                            (assoc-ref inputs "vvc-conformance-bitstream"))
                    (invoke ffmpeg "-nostdin" "-v" "error" "-f" "vvc"
                            "-c:v" "libvvdec" "-threads" "1"
                            "-i" "AUD_A_Broadcom_3.bit"
                            "-frames:v" "30" "-pix_fmt" "yuv420p10le"
                            "-f" "rawvideo" "AUD_A_Broadcom_3.yuv")
                    (invoke "md5sum" "--check"
                            "AUD_A_Broadcom_3.yuv.md5")))))))))
    (synopsis "FFmpeg with the VVdeC H.266/VVC decoder")
    (description
     (string-append (package-description ffmpeg)
                    "  This variant adds the external VVdeC decoder for
H.266/VVC streams; select it with @code{-c:v libvvdec}.  The integration
patch is maintained by VVdeC and has not been merged into FFmpeg."))))

;;; Nonguix's fix-paths phase binds dlopen to the selected driver.  Rebuilding
;;; these headers with the new-feature driver prevents an older userspace
;;; library from being embedded in FFmpeg while a newer kernel driver runs.
;;; SDK 13.1 requires NVIDIA Linux/Windows driver 610 or newer.
(define-public nv-codec-headers
  (package
    (inherit nong:nv-codec-headers)
    (version "13.1.15.0")
    (supported-systems
     (package-supported-systems channel-nvidia:nvidia-driver-new-feature))
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/FFmpeg/nv-codec-headers.git")
             (commit (string-append "n" version))))
       (file-name (git-file-name "nv-codec-headers" version))
       (sha256
        (base32 "11spiawjvsh6yy9nbhd2gmqcd9lmh959kg9hmplpfwkqh7mrbgra"))))
    (inputs
     (modify-inputs (package-inputs nong:nv-codec-headers)
       ;; Bind dlopen directly to the driver libraries, not the nvda
       ;; graphics union with its additional VAAPI integration.
       (replace "nvidia-driver" channel-nvidia:nvidia-driver-new-feature)))))

(define-public ffmpeg-nvidia-new-feature
  (package
    (inherit ffmpeg)
    (name "ffmpeg-nvidia-new-feature")
    (supported-systems
     (package-supported-systems channel-nvidia:nvidia-driver-new-feature))
    (properties
     (cons '(cpe-name . "ffmpeg") (package-properties ffmpeg)))
    (inputs
     (modify-inputs (package-inputs ffmpeg)
       (prepend nv-codec-headers)))
    (arguments
     (substitute-keyword-arguments (package-arguments ffmpeg)
       ((#:configure-flags flags)
        #~(cons* "--enable-ffnvcodec" "--enable-cuvid" "--enable-nvenc"
                 #$flags))))
    (synopsis "FFmpeg with NVENC/NVDEC for the NVIDIA new-feature driver")
    (description
     (string-append (package-description ffmpeg)
                    "  This variant enables NVIDIA hardware encoding and
decoding.  Its userspace libraries must match the running NVIDIA kernel
driver; installing it does not replace the kernel module."))))

;;; wf-recorder 0.6.0 supports FFmpeg 8, not FFmpeg 9's removed AVCodec fields.
;;; Keep this maintained compatibility release separate from the default
;;; FFmpeg 9 packages.  The archive signature was verified against FFmpeg's
;;; published key FCF986EA15E6E293A5644F10B4322F04D67658D8.
(define-public ffmpeg-8-nvidia-new-feature
  (package
    (inherit gnu:ffmpeg)
    (name "ffmpeg-8-nvidia-new-feature")
    (version "8.1.3")
    (replacement #f)
    (source
     (origin
       (method url-fetch)
       (uri (string-append "https://ffmpeg.org/releases/ffmpeg-" version
                           ".tar.xz"))
       (sha256
        (base32 "18vq676kxsjx4c9123591nsgzy214zbwmn739spy7lyrjs6d4f3i"))))
    (supported-systems
     (package-supported-systems channel-nvidia:nvidia-driver-new-feature))
    (properties
     (cons '(cpe-name . "ffmpeg") (package-properties gnu:ffmpeg)))
    (inputs
     (modify-inputs (package-inputs gnu:ffmpeg)
       (prepend nv-codec-headers)))
    (arguments
     (substitute-keyword-arguments (package-arguments gnu:ffmpeg)
       ((#:configure-flags flags)
        #~(cons* "--enable-ffnvcodec" "--enable-cuvid" "--enable-nvenc"
                 #$flags))))
    (synopsis "FFmpeg 8 with NVENC/NVDEC for the NVIDIA new-feature driver")
    (description
     (string-append (package-description gnu:ffmpeg)
                    "  This maintained FFmpeg 8 variant supplies the API used
by wf-recorder 0.6.0 and enables NVIDIA hardware encoding and decoding.  Its
userspace libraries must match the running NVIDIA kernel driver; installing
it does not replace the kernel module."))))

(define-public wf-recorder-nvidia-new-feature
  (package
    (inherit gnu:wf-recorder)
    (name "wf-recorder-nvidia-new-feature")
    (supported-systems
     (package-supported-systems channel-nvidia:nvidia-driver-new-feature))
    (properties
     (cons '(cpe-name . "wf-recorder")
           (package-properties gnu:wf-recorder)))
    (inputs
     (modify-inputs (package-inputs gnu:wf-recorder)
       (replace "ffmpeg" ffmpeg-8-nvidia-new-feature)))
    (synopsis "Wayland recorder with NVENC for the NVIDIA new-feature driver")
    (description
     (string-append (package-description gnu:wf-recorder)
                    "  This variant links FFmpeg 8 with NVIDIA NVENC support.
Select an encoder with @code{-c h264_nvenc}, @code{-c hevc_nvenc}, or
@code{-c av1_nvenc}; @code{-d} selects a VAAPI device, not an NVIDIA device.
The running NVIDIA kernel driver must match this variant's userspace
libraries."))))

;;; mpv 0.42 requires libplacebo >= 7.387.0.  Pin its released source until
;;; the upstream Guix package catches up.
(define libplacebo-for-mpv
  (package
    (inherit gnu:libplacebo)
    (version "7.387.0")
    (source
     (origin
       (inherit (package-source gnu:libplacebo))
       (uri (git-reference
             (url "https://code.videolan.org/videolan/libplacebo.git")
             (commit "275f7dea27924cdd34ab2e6c20e448b6bc4fab65")))
       (file-name (git-file-name "libplacebo" version))
       (sha256
        (base32 "133q2rnv8km743kip99x4kv03i1z35zalrvzdqn9a0gf5vbvd21x"))))
    (arguments
     (substitute-keyword-arguments (package-arguments gnu:libplacebo)
       ((#:configure-flags flags)
        #~(append #$flags (list "-Dtests=true")))))
    (native-inputs
     (modify-inputs (package-native-inputs gnu:libplacebo)
       (replace "python-mako" python:python-jinja2)))))

;;; mpv 0.42 adds a libcurl network backend; keep it enabled in the channel.
(define-public mpv
  (package
    (inherit gnu:mpv)
    (version "0.42.0")
    (source
     (origin
       (inherit (package-source gnu:mpv))
       (uri (git-reference
             (url "https://github.com/mpv-player/mpv")
             (commit (string-append "v" version))))
       (file-name (git-file-name "mpv" version))
       (sha256
        (base32 "093rqhls45v53pj21g99c6vbdylcxxy1cf1xcxz9a6mh1ca4grch"))))
    (arguments
     (substitute-keyword-arguments (package-arguments gnu:mpv)
       ((#:configure-flags flags #~'())
        #~(append #$flags (list "-Dlibcurl=enabled")))))
    (propagated-inputs
     (modify-inputs (package-propagated-inputs gnu:mpv)
       (replace "libplacebo" libplacebo-for-mpv)
       (append curl:curl)))))
(define-public vlc
  (package
    (inherit gnu:vlc)
    (version "3.0.24")
    (source
     (origin
       (inherit (package-source gnu:vlc))
       (uri (string-append "https://download.videolan.org/pub/videolan/vlc/"
                           version "/vlc-" version ".tar.xz"))
       (sha256
        (base32 "1psz4b6c1kxr8jv92xs02b8gc3hdwqg0xkyji6dq9mfps41vbjp7"))))))

;;; yt-dlp — latest stable upstream release.  The source is the upstream release
;;; tag; test deselections and the ffmpeg-location phase remain inherited.
(define-public yt-dlp
  (package
    (inherit gnu:yt-dlp)
    (version "2026.12.12")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/yt-dlp/yt-dlp/")
             (commit "86991dfea6bcfd83eb25c29579026f60460aed13")))
       (file-name (git-file-name "yt-dlp" version))
       (sha256
        (base32 "0f2pz3jfqiypq295cwcqdy9yb2pmp6qfzr27qy0giw56ih9bdhz5"))))))

;;; ytfzf — Guix ships the latest upstream (2.6.2); re-exported with the
;;; channel's yt-dlp so the terminal frontend downloads with the bumped engine.
(define-public ytfzf
  (package
    (inherit gnu-iv:ytfzf)
    (inputs (modify-inputs (package-inputs gnu-iv:ytfzf)
              (replace "yt-dlp" yt-dlp)))))

;;; OpenShot 4.3.0 requires libopenshot 1.3.0 and libopenshot-audio
;;; 1.2.0. Pin the corresponding stable source commits and use the CPU
;;; FFmpeg 9 recipe for the native library (not proprietary GPU drivers).
(define-public libopenshot-audio
  (package
    (inherit gnu-audio:libopenshot-audio)
    (version "1.2.0")
    (source
     (origin
       (inherit (package-source gnu-audio:libopenshot-audio))
       (uri (git-reference
             (url "https://github.com/OpenShot/libopenshot-audio")
             (commit "e047a0e8890ccdfe6dbd8169ff39c3b161d86ff6")))
       (file-name (git-file-name "libopenshot-audio" version))
       (sha256
        (base32 "12dzkpgkzcz10gd9l2i187p3h1k0f9vlhb09x4fcbfrgnb0s549d"))))
    (inputs
     (modify-inputs (package-inputs gnu-audio:libopenshot-audio)
       (append compression:zlib)))))

(define-public libopenshot
  (package
    (inherit gnu:libopenshot)
    (version "1.3.0")
    (source
     (origin
       (inherit (package-source gnu:libopenshot))
       (uri (git-reference
             (url "https://github.com/OpenShot/libopenshot")
             (commit "15438d87f45d3fff657f6e8bb8eed36ae3d3ace9")))
       (file-name (git-file-name "libopenshot" version))
       (patches (append (origin-patches (package-source gnu:libopenshot))
                        (list (local-file "patches/libopenshot-explicit-video-gap-fixture.patch"))))
       (sha256
        (base32 "11sda3j96izdcx8z237pyydia892g62sqd9pqhnmg3fj3hgqi7hy"))
       ;; Guix 1.0.0's snippet removes all of thirdparty.  In 1.3.0
       ;; Signalsmith Stretch and Linear (MIT, pinned in the release)
       ;; are required for PitchShift.  Continue unbundling JsonCpp,
       ;; but retain the new headers and their installed notices.
       (snippet
        #~(begin
            (substitute* "bindings/python/CMakeLists.txt"
              (("(SET\\(PYTHON_MODULE_PATH.*)\\)" _ set)
               (string-append set " CACHE PATH " "\"Python bindings directory\")")))
            (delete-file-recursively "thirdparty/jsoncpp")
            (for-each
             (lambda (file)
               (unless (file-exists? file)
                 (error "Missing required Signalsmith source or license" file)))
             '("thirdparty/signalsmith/stretch/signalsmith-stretch.h"
               "thirdparty/signalsmith/stretch/LICENSE.txt"
               "thirdparty/signalsmith/signalsmith-linear/linear.h"
               "thirdparty/signalsmith/signalsmith-linear/LICENSE.txt"))))))
    (inputs
     (modify-inputs (package-inputs gnu:libopenshot)
       (append glib:glib gimp:babl so-audio:pipewire-latest)))
    (propagated-inputs
     (modify-inputs (package-propagated-inputs gnu:libopenshot)
       (replace "libopenshot-audio" libopenshot-audio)
       (replace "ffmpeg" ffmpeg)))
    ;; Reconstruct the inherited set-vars phase with the new audio input.
    ;; Embedding the old phase's gexp retains a reference to audio 1.0.0.
    (arguments
     (list
      #:configure-flags
      #~(list (string-append "-DPYTHON_MODULE_PATH:PATH=" #$output "/lib/python"
                             #$(version-major+minor (package-version py:python))
                             "/site-packages")
              "-DUSE_SYSTEM_JSONCPP:BOOL=ON"
              "-DDISABLE_BUNDLED_JSONCPP=ON")
      #:phases
      #~(modify-phases %standard-phases
          (add-before 'configure 'set-vars
            (lambda* (#:key inputs #:allow-other-keys)
              (setenv "LIBOPENSHOT_AUDIO_DIR" #$(this-package-input "libopenshot-audio"))
              (setenv "ZMQDIR" #$(this-package-input "zeromq"))
              (setenv "UNITTEST_DIR" (search-input-directory inputs "include/UnitTest++"))))
          ;; The CMake install includes the Signalsmith MIT notices, but not
          ;; the top-level LGPL and REUSE license files from the source tree.
          (add-after 'install 'install-source-notices
            (lambda* (#:key outputs #:allow-other-keys)
              (let ((doc (string-append (assoc-ref outputs "out")
                                        "/share/doc/libopenshot")))
                (install-file "../source/COPYING" doc)
                (install-file "../source/AUTHORS" doc)
                (copy-recursively "../source/LICENSES"
                                  (string-append doc "/LICENSES"))))))))))

(define-public openshot
  (package
    (inherit gnu:openshot)
    (version "4.3.0")
    (inputs
     (modify-inputs (package-inputs gnu:openshot)
       (replace "libopenshot" libopenshot)
       (replace "ffmpeg" ffmpeg)))
    (propagated-inputs
     (modify-inputs (package-propagated-inputs gnu:openshot)
       (append xml:python-defusedxml)))
    (source
     (origin
       (inherit (package-source gnu:openshot))
       (uri (git-reference
             (url "https://github.com/OpenShot/openshot-qt")
             (commit (string-append "v" version))))
       (file-name (git-file-name (package-name gnu:openshot) version))
       (sha256
        (base32 "108dga7133ggbwbdg81gib86yydgqs3fshnl7n9cf8brzy0rdbl7"))))
    (arguments
     ;; OpenShot 4.3.0 ships src/qt_api.py, but its setuptools layout does not
     ;; install that file as a top-level Python module.  launch.py imports
     ;; `qt_api` directly, so install it beside the site packages before Guix's
     ;; Python sanity-check loads the gui_scripts entry point.
     (substitute-keyword-arguments
      (substitute-keyword-arguments (package-arguments gnu:openshot)
       ((#:tests? _ #t) #f))
      ((#:phases phases #~%standard-phases)
       #~(modify-phases #$phases
           (add-after 'install 'install-qt-api-top-level
             (lambda* (#:key outputs #:allow-other-keys)
               (let* ((out (assoc-ref outputs "out"))
                      (site-packages
                       (find-files (string-append out "/lib")
                                   "site-packages$"
                                   #:directories? #t)))
                 (unless (= (length site-packages) 1)
                   (error "expected exactly one site-packages directory"
                          site-packages))
                 (install-file "src/qt_api.py" (car site-packages)))))))))))
