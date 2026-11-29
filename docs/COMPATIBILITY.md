# Compatibility

The stable BatteryHub process and installer support the Windows versions and
taskbar layouts listed in `README.md`. This preparation run built x64 release
artifacts but did not launch the application or Explorer.

The native Personal-XAML adapter is experimental and gated to its exact
validated Windows build, Explorer architecture, taskbar DLL hash, PDB hash, and
PDB GUID/age. Symbols alone do not validate the private taskbar ABI. Central
placement, vertical taskbars, secondary displays, Windows 10, and other Windows
11 builds are not newly declared compatible.

The repository includes protocol fixtures for many devices. Astro A50 Gen 5
and Pulsar XS-1 TenZ support have device-specific code and test fixtures, but
this preparation run did not have those devices attached and does not add any
physical hardware validation claim. See the support table and validation note
in `README.md` before release.
