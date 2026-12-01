# Architecture

The Rust taskbar process enumerates HID and Bluetooth devices, dispatches
vendor-specific read-only report handling, maintains settings and local battery
history, and renders the taskbar strip and dashboard. The graphical setup is a
separate Rust program that embeds the application and manages installation,
update, rollback, and uninstall.

The experimental XAML mode adds a supervisor, shared-memory surface publisher,
and C++ Explorer adapter. Each application and mapping has product-specific
identities. The adapter checks the exact Explorer process, taskbar DLL and PDB
identity, and detaches on failure. The stable fallback remains available.

Central placement adds a separate slot and reservation strategy in the private
Explorer taskbar tree. Current research confirms the observed visual-tree
shape, but does not validate reflow under pinned/open/closed/reordered apps or
production compatibility. Keep the feature experimental until those behaviors
are physically tested on each supported Windows build.
