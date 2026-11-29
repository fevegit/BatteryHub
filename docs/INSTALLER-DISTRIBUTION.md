# Installer distribution

BatteryHub's graphical setup is a native Rust program in `installer/`. The
release build embeds the app and supports install, update, rollback, and
uninstall; it does not use Inno Setup. The portable ZIP contains the application,
license, and user documentation without requiring Rust, Visual Studio, or
PowerShell from end users.

The installer process must not require administrator rights for the current
per-user installation. Keep its file replacement checks, checksum/signature
validation, preference preservation, and rollback behavior intact.
