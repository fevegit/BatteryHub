# Building and packaging

## Requirements

- Windows x64 and the Rust MSVC toolchain pinned by `rust-toolchain.toml`.
- Visual Studio 2022 C++ Build Tools for the experimental XAML adapter.
- PowerShell for maintainer scripts. Inno Setup is required only to build the native-preview setup package.

## Tests and stable release files

```powershell
cargo test --locked
cargo test --features experimental-xaml --locked
cargo test --manifest-path installer/Cargo.toml --locked
./build-release.ps1
```

`build-release.ps1` produces the stable tray release setup and portable ZIP plus `release/SHA256SUMS.txt`. It signs the manifest only when the maintainer deliberately provisions a release key. Never commit private signing material. Remote release access remains disabled until the official repository and public key are configured.

## Experimental native preview

Build the bundled native candidate with `scripts/Build-ExperimentalPreview.ps1`. Package its portable ZIP with:

```powershell
./scripts/Package-ExperimentalPreview.ps1 -OutputDirectory C:\path\to\fresh-output
```

The graphical native-preview installer is a separate package:

```powershell
./scripts/Package-ExperimentalPreviewInstaller.ps1 `
  -OutputDirectory C:\path\to\fresh-installer-output `
  -InnoCompiler 'C:\path\to\ISCC.exe'
```

Both packages embed a source archive made from the checked-out commit and contain the native host/adapter wrapper, metadata, and compatibility notes. They exclude the matching Microsoft PDB, private signing keys, and user data. These are native-preview packages, not tray-only packages; the application falls back to tray mode when native safety checks fail. Authenticode signing is not configured. See `docs/COMPATIBILITY.md` before distribution.

ative-preview-26300.9818 with matching 	askbar.dll, Visual Studio C++ Build Tools, Rust 1.99.0, and ISCC_PATH. It uploads portable/installer artifacts for review and does not create releases. Keep untrusted pull requests on hosted CI runners.

The GitHub Actions native-preview workflow is manual-only, runs on the repository's default branch, and requires a dedicated Windows runner labeled `native-preview-26300.9818` with matching `taskbar.dll`, Visual Studio C++ Build Tools, Rust 1.99.0, and `ISCC_PATH`. It uploads portable and installer artifacts for review and does not create releases. Keep untrusted pull requests on hosted CI runners.
