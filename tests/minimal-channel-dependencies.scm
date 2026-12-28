;;; SPDX-License-Identifier: GPL-3.0-or-later
;;; Validate the isolated compatibility modules without importing external
;;; desktop or VPN-service channels. No daemon or network operation is run.
(use-modules (guix packages) (gnu services) (gnu services shepherd)
             ((gnu packages xdisorg) #:prefix gnu:)
             ((securityops packages wayland-clipboard) #:prefix local:)
             ((securityops packages vpn) #:prefix so:)
             ((securityops services mullvad) #:prefix vpn:)
             (srfi srfi-1))

(define (assert-equal expected actual message)
  (unless (equal? expected actual) (error message expected actual))
  (format #t "PASS ~a~%" message))

(define config (vpn:mullvad-daemon-configuration))
(assert-equal so:mullvad-vpn-desktop
              (vpn:mullvad-daemon-configuration-mullvad-vpn-desktop config)
              "default package comes from SecurityOps")
(assert-equal "root" (vpn:mullvad-daemon-user config) "root daemon default")
(assert-equal "root" (vpn:mullvad-daemon-group config) "root group default")
(assert-equal '("/etc/mullvad-vpn" "/var/cache/mullvad-vpn"
                "/var/lib/mullvad-vpn" "/var/log/mullvad-vpn")
              (list (vpn:mullvad-daemon-configuration-configdir config)
                    (vpn:mullvad-daemon-configuration-cachedir config)
                    (vpn:mullvad-daemon-configuration-datadir config)
                    (vpn:mullvad-daemon-configuration-logdir config))
              "daemon directories preserved")
(define services (vpn:mullvad-daemon-shepherd-services config))
(assert-equal '((mullvad-early-boot-blocking) (mullvad-daemon))
              (map shepherd-service-provision services) "early boot service preserved")
(assert-equal '(mullvad-early-boot-blocking networking)
              (shepherd-service-requirement (cadr services))
              "daemon depends on early firewall and networking")
(assert-equal '(#t #f) (map shepherd-service-one-shot? services) "one-shot early firewall")
(assert-equal '(#f #t) (map shepherd-service-respawn? services) "daemon respawn policy")
(assert-equal 'mullvad-daemon (service-type-name vpn:mullvad-daemon-service-type) "service name preserved")
(assert-equal (package-version gnu:wl-clipboard)
              (package-version local:wl-clipboard-wayland) "inherited clipboard version")
(assert-equal "wl-clipboard" (package-name local:wl-clipboard-wayland) "existing binary package name")
(assert-equal "xdg-utils-wayland"
              (package-name (cadr (assoc "xdg-utils" (package-inputs local:wl-clipboard-wayland))))
              "Wayland XDG dependency selected")
(assert-equal #f (assoc "xprop" (package-inputs local:xdg-utils/wayland)) "no X property tool in XDG")
(assert-equal #f (assoc "xset" (package-inputs local:xdg-utils/wayland)) "no X screensaver tool in XDG")
