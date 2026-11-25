# BatteryHub UX phase 1 research

## Refresh scheduler

BatteryHub has one central taskbar timer for the global interval. Each read runs through `poll_async` on a worker, and `App::polling` prevents overlapping reads. Device-change notifications are serialized behind the active read. Traditional builds also run a short targeted check for selected sleeping/offline receivers and headset radios; `experimental-xaml` deliberately disables that quick path. Drivers share the same enumerated HID collection list, but their protocol transactions are not uniformly cacheable or safe to defer.

An individual interval or an adaptive interval would therefore need driver-level scheduling metadata and evidence about each protocol's latency and cost. The current code has neither, and there is no measured reduction to support changing cadence. This phase keeps the central interval and connection-change behavior unchanged. No additional HID queries, timers, or polling threads were added for the new UI features.

## XAML host compatibility

The experimental native taskbar adapter is guarded by a deliberately exact preflight: Windows 11 26H2 build 26300.9818, x64 Explorer, a horizontal primary taskbar, expected `taskbar.dll` and `Taskbar.pdb` SHA-256 values, and matching PDB GUID/age. It also requires a live BatteryHub surface and detaches on host or publisher failure. The normal widget remains the fallback.

The source includes version/hash/PDB gates because the adapter depends on private Explorer taskbar internals. A broader build range cannot be inferred from a matching public API, and no other build has a validated ABI/hash/test record in this checkout. The gate remains unchanged. Microsoft documents a public symbol server and local symbol caches; that provides a legitimate way to obtain candidate symbols, but symbols alone do not validate private structure layouts or call behavior. A future compatibility entry needs its own exact image/PDB identity, adapter offsets or resolved symbols, host-thread checks, failure/detach validation, and physical tests on that build. This phase does not declare any additional Windows build supported.

## Drag animation and idle work

The widget already animates insertions, removals, and reordered neighbors in the shared pixel renderer used by Grouped and Individual XAML layouts. It uses short-lived timer frames and kills the timer when slides and presence transitions finish. No parallel animation system was added. When Windows reports client-area animations disabled through `SPI_GETCLIENTAREAANIMATION`, appearance/removal transitions and reorder slides settle immediately; dragging still tracks the pointer and the insertion/drop calculation is unchanged.

## Validation limits

The new alert state is updated only from existing device reads. Full-charge alerts require an observed transition and default off; an initial reading already full establishes state without emitting an alert. Time estimates use the existing history/statistics and remain hidden until `time_left` has enough measured data. Physical verification of toast timing, taskbar slot release/recovery, visual geometry, and memory/working-set impact is still required; this document does not claim those measurements.

The native Win32 menus retain their native keyboard and accessibility behavior. The custom-drawn dashboard and hover card were not converted to UI Automation providers in this phase, so their reader/navigation support remains unverified.
