# Human review before publication

## Evidence available for this candidate

- Branch `prep/publication-2026`, source commit `dd041c986f93564c615ad6a6879d386fa19588b2` before this documentation commit.
- The isolated native preview ran on Windows 11 Pro x64 build 26300.9818 with QuotaHub. The real taskbar crop is `res/publication-taskbar-candidates.png`; it is a single machine/layout capture, not a full compatibility matrix.
- The current idle process sample and older, separately labeled stable benchmark are reported in `README.md`. The 30-second sample is not a benchmark and did not measure disk writes.
- The packaged native-preview installer and portable ZIP were built from this candidate. See the release artifact checksums prepared alongside the publication package. This does not constitute a clean-account install/uninstall test.
- Remote updates remain disabled. No repository was created, no workflow was dispatched, and nothing was uploaded or published.

## Required maintainer decisions/checks

- Choose the official repository owner/name and maintainers. The existing upstream remote must not be used as the publication destination by accident. Configure a new fork/remote only after the owner is confirmed.
- Confirm GPL-3.0-or-later source and notices accompany every binary distribution; review `THIRD_PARTY_NOTICES.md` and the retained upstream history.
- Configure the official updater repository and public verification key through a reviewed change before enabling remote updates. Until then, keep the compile-time remote gate closed.
- The native adapter is validated only for the exact Windows 11 x64 build and primary horizontal taskbar stated in `docs/COMPATIBILITY.md`. Physical drag, every application rearrangement, secondary/vertical taskbars, other DPI/builds, Explorer recovery, and a clean-account install/uninstall remain outside the evidence recorded here.
- Astro A50 Gen 5 and Pulsar XS-1 TenZ appeared with real percentages in the captured candidate. Full standby, cable/receiver, disconnect/reconnect, and charge-state transition matrices were not run in this final publication pass.
- The installer has no official Authenticode signature. Do not instruct users to disable Windows security protections.
- `actionlint` was not installed in the preparation environment. Workflow references were checked for full-length SHA pins by static inspection; CI and draft-release workflows were not dispatched.
- No new duplicate dependency or hosted security scan is represented by this checklist. Consult existing audit artifacts and inspect post-snapshot changes separately before publication.
- Confirm that no public donation account exists before adding a `FUNDING.yml`; the placeholder file was removed. Donations remain optional and no link is advertised.