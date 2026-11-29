# Building and packaging

## Requirements

- Windows x64 and Rust 1.99.0 MSVC toolchain.
- Visual Studio 2022 C++ Build Tools for the experimental XAML adapter.
- PowerShell for the maintainer scripts.

## Tests and release files

```powershell
cargo +1.99.0-x86_64-pc-windows-msvc test --locked
cargo +1.99.0-x86_64-pc-windows-msvc test --features experimental-xaml --locked
cargo +1.99.0-x86_64-pc-windows-msvc test --manifest-path installer/Cargo.toml --locked
./build-release.ps1
```

`build-release.ps1` produces the graphical setup EXE, a portable ZIP containing
`BatteryHub.exe`, `README.md`, and `LICENSE`, and `release/SHA256SUMS.txt`.
It does not sign releases unless a maintainer has deliberately provisioned the
local signing key. Never commit private signing material.

`scripts/Build-ExperimentalPreview.ps1` builds the optional native bridge and
portable experimental wrapper; it is not the stable installer. Do not publish
or install that preview without the required hardware and exact-build review.
