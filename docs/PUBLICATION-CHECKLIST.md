# Native Public Preview publication record

- Repository: `fevegit/BatteryHub`, the renamed public fork of `ferloom/Wireless-Device-Battery-Monitor`; upstream history and attribution are retained.
- Release: `v1.7.4`, Native Public Preview. Asset manifests record the exact source commit.
- The package contains the native host and adapter with tray fallback. It was validated only on Windows 11 x64 build 26300.9818 with the primary horizontal taskbar; secondary/vertical taskbars and other builds are unsupported. The installer is unsigned by Authenticode.
- Remote updates remain disabled until a production signing key is configured.
- Full-history Gitleaks flagged two throwaway public-key fixtures in an old signature test; manual review confirmed they are not live credentials. Cargo audit found no known advisory in the current dependency locks. Codex Security is blocked before threat modeling, so this is not a complete audit.
- The captured taskbar image documents one machine. It is not a compatibility matrix or proof of every physical interaction. See `docs/COMPATIBILITY.md` for limits.
- GPL-3.0-or-later source and third-party notices accompany the binaries. No donation link is configured.
