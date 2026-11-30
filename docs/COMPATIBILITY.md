# Compatibility

## Stable tray release

The stable tray implementation retains its compatibility claims from the project README. This note does not expand that matrix.

## Native preview

The optional native XAML adapter is experimental and gated to the exact Windows build, Explorer architecture, taskbar DLL hash, PDB hash, and PDB GUID/age embedded in its host. Public symbols and a successful build alone do not validate the private taskbar ABI.

The native candidate was run alongside QuotaHub on Windows 11 Pro x64, build 26300.9818, on the primary horizontal taskbar. A real taskbar capture showed both widgets and existing tray elements. Tested placement included the tray-adjacent anchor; this evidence applies only to that machine/build/layout. It does not establish support for other Windows builds, vertical or secondary taskbars, other DPI settings, Explorer restarts, or every application rearrangement scenario. The adapter returns to the tray fallback when its safety checks fail.

Astro A50 Gen 5 and Pulsar XS-1 TenZ were present in the candidate capture with real displayed percentages. That snapshot does not constitute a complete hardware validation of standby, disconnect/reconnect, charging transitions, or all supported devices. See the project README for device-specific support provenance.