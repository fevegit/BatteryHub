# Building and packaging

## Requirements

- Windows x64 and Rust 1.99.0 MSVC toolchain.
- Visual Studio 2022 C++ Build Tools for the experimental XAML adapter.
- PowerShell for maintainer scripts.

## Tests and stable release files

```powershell
cargo +1.99.0-x86_64-pc-windows-msvc test --locked
cargo +1.99.0-x86_64-pc-windows-msvc test --features experimental-xaml --locked
cargo +1.99.0-x86_64-pc-windows-msvc test --manifest-path installer/Cargo.toml --locked
./build-release.ps1
```

`build-release.ps1` produces the setup EXE, stable tray-only portable ZIP, and `release/SHA256SUMS.txt`. It signs the manifest only when the maintainer has deliberately provisioned a release key. Never commit private signing material. Remote release access remains disabled until the official repository and public key are configured.

## Experimental native preview

Run `scripts/Build-ExperimentalPreview.ps1`, then package the resulting bundled `BatteryHub-Central.exe` without launching it:

```powershell
./scripts/Package-ExperimentalPreview.ps1 -OutputDirectory C:\path\to\fresh-output
```

The separate ZIP is experimental and portable only. It contains the embedded native host/adapter wrapper, metadata and compatibility notes; no installer, updater or PDB. Exact OS/taskbar gates remain in force. It is not the stable tray package.
