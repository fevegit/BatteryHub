# Human review before publication

- Choose the official repository name, owner, maintainers, and private security
  contact. No repository was created or pushed by this preparation.
- Replace GitHub download, issue, and badge links that still point to the
  upstream ferloom repository only after the new official project location is
  known; retain upstream attribution and contributor credits.
- Review device and third-party protocol attributions and GPL obligations.
  Re-run dependency, license, and secret scans after resolving any audit items.
- Remote updates are compile-time disabled in this preparation branch. Keep
  that gate closed until `update::REPO` points to the official repository and
  the public signing key, signed checksum workflow, and release permissions
  have been configured and reviewed.
- Confirm the `v1.7.4` setup and portable archive on a clean Windows account;
  test install, preference preservation, update, rollback, and uninstall.
  This run built the files but did not execute the installer.
- Validate Astro A50 Gen 5 and Pulsar XS-1 TenZ with the physical devices and
  their cable/receiver transitions. This run used recorded fixtures only.
- Test the central XAML reservation against pinned, opening, closing, and
  reordered apps, plus Grouped/Individual drag, DPI, vertical/horizontal layout,
  multiple displays, host failure, and both app start/exit orders. The adapter
  and offline C++ tests passed, but live Explorer coexistence was not run.
- Measure idle/interacting CPU, resident/private memory, write frequency, and
  simultaneous consumption on the target Windows system. No comparable live
  benchmark was run in this pass.
- Review the manual draft-release workflow and signing-key process. The
  workflow was not dispatched; no release was uploaded or published.
