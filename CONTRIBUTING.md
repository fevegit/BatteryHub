# Contributing

Focused fixes, device reports, translations, and hardware validation are
welcome. Search existing issues first and include exact device model, USB VID/PID,
connection mode, Windows version, and the BatteryHub commit tested.

## Device support

- Keep HID requests read-only and validate report size, identity, and response
  fields before interpreting values.
- Add recorded protocol fixtures and unit tests; redact serial numbers and other
  identifying data from captures.
- State whether a driver was tested on physical hardware. A passing fixture is
  not hardware validation.
- Preserve existing device support and cite every protocol source and license.

## Code changes

- Run `cargo +1.99.0-x86_64-pc-windows-msvc test --locked` and
  `cargo +1.99.0-x86_64-pc-windows-msvc test --manifest-path installer/Cargo.toml --locked`.
- For native XAML work, also run `scripts/Build-ExperimentalPreview.ps1` and
  record exact Explorer, `taskbar.dll`, PDB identity, and Windows build.
- Do not weaken process, image, symbol, host-thread, shared-memory, or detach
  checks. Do not test by restarting Explorer or altering drivers/firmware.
- Describe manual checks and hardware that were unavailable.

Pull requests require maintainer review for device regressions, safety,
licensing, installer behavior, and compatibility. Keep credentials, private
device captures, and generated release binaries out of commits.
