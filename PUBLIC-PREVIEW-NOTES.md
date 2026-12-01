# BatteryHub v1.7.4 — Public Preview

This preview contains the native taskbar host and adapter together with the tray fallback, a per-user graphical installer, and a portable ZIP. It is an unofficial community fork and is not endorsed by the upstream authors.

- Tested native configuration: Windows 11 x64 build 26300.9818, primary horizontal taskbar, with the exact Explorer, `taskbar.dll`, and Microsoft symbol identities checked by the host. Other builds, vertical taskbars, and secondary taskbars are unsupported by this native preview; failed safety checks fall back to the notification area.
- The installer has no official Authenticode signature. Windows may show its normal publisher or SmartScreen notice; do not disable Windows protections.
- Remote update checks/downloads remain disabled because no production signing key is configured. Publishing this repository does not enable them.
- Security coverage is limited: full-history Gitleaks flagged two historical throwaway test public-key fixtures, manually confirmed not to be live credentials. Dependency review found no known advisory in the current locks. Codex Security remains blocked before threat modeling; this is not a completed security audit.
- Includes BatteryHub source and `THIRD_PARTY_NOTICES.md` under GPL-3.0-or-later.
- Astro A50 Gen 5 and Pulsar XS-1 TenZ support is included; see the README for the recorded physical validation scope.

This is a free preview. Bug reports, suggestions, and pull requests are welcome; I review contributions when I have time.
