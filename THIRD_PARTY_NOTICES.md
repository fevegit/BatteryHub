# Third-party notices

BatteryHub is distributed under GPL-3.0-or-later. Preserve the root `LICENSE`,
source-file notices, contributor credits, and protocol-source attributions in
all redistributions.

## Original project and contributors

This Rust application is a recode of Wireless Device Battery Monitor by
krisgfx9 and contributors, maintained by ferloom. The original project's
device protocols, behavior, and visual design are credited in `README.md`; the
Personal-XAML taskbar bridge and central-position experiments also retain
BatteryHub attribution. Upstream reference:
<https://github.com/ferloom/Wireless-Device-Battery-Monitor>.

Individual drivers and protocol implementations identify their source, author,
license, and hardware-validation status in file headers and the Supported
devices section of `README.md`. Keep those notices when moving or adapting a
driver. In particular, some protocol references derive from projects under
MIT, Apache-2.0, or other licenses; GPL-3.0 does not erase those attribution
requirements.

## Dependencies and native components

The root and installer `Cargo.lock` files pin Rust dependencies. Audit each
manifest and lockfile before a release. Native Windows APIs and toolchains are
not redistributed as BatteryHub code. The separately built experimental XAML
adapter is GPL-3.0-or-later and must remain paired with its source and license.
