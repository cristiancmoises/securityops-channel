# ProxyChains NG 4.18 validation

2026-12-23: the [upstream stable release](https://github.com/rofl0r/proxychains-ng/releases/tag/v4.18)
was verified and its source commit and Guix fixed-output digest are pinned.
The GPLv2 source contains COPYING. The isolated build-farm job used the
exact Guix derivation computed by the authenticated workstation channels,
rather than the farm's older channel generation:

- derivation: `/gnu/store/v8f8r7lqm9flqh96jw76lhhx64pbq9bf-proxychains-ng-4.18.drv`
- output: `/gnu/store/h5s2gkh7h2ay3rhjfikk7bk1w53cvkyp-proxychains-ng-4.18`

Build succeeded. The wrapper loaded libproxychains4.so and reported
ProxyChains NG 4.18 while launching a harmless local command. A synthetic
SOCKS5 listener and destination both bound to loopback accepted the
expected handshake and returned the exact reversed mock payload. The
test used temporary local configuration and did not connect to external
destinations or alter the workstation profile or network policy.

This validates the exercised x86_64 Linux use case, not every proxy
protocol, application or network path. The output closure contains
ProxyChains NG, Bash, glibc and GCC runtime libraries.
