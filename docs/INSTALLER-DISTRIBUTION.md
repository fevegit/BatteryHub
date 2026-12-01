# Installer distribution

BatteryHub has a stable Rust installer and a separate native-preview installer built with Inno Setup. The preview installer is per-user and does not replace the stable BatteryHub installation. The portable ZIP includes the app, native host/adapter, license, source archive, and user documentation.

The Inno Setup compiler is a maintainer build tool and is not bundled for end users. The local compiler previously used here is Inno Setup 6.7.3. As of 2026-11-30, the official revision history lists 6.7.4 (2026-10-28); it fixes a RedirectionGuard inheritance issue for child processes started by Setup. Recheck and prefer a current verified compiler before a public production release.

The official purchase terms do not ask non-commercial users to buy a license. They define a commercial user as a for-profit organization or individual/freelancer exceeding USD 5,000 annual revenue; monetary donations for open-source/freeware count toward that threshold. The vendor asks commercial users to purchase a license. The repository now links to Ko-fi through `.github/FUNDING.yml`; donation totals are not tracked here. Reassess the current terms against total annual revenue (including monetary donations for open-source/freeware) before using Inno Setup commercially; CI machines that invoke the compiler count as users under those terms.

- [Official commercial license terms](https://jrsoftware.org/inno-setup/purchase)
- [Official Inno Setup revision history](https://jrsoftware.org/files/is6-whatsnew.htm)

These are maintainer tool terms. Keep the Inno Setup compiler out of BatteryHub distributions.
