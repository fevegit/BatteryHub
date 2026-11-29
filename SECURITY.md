# Security policy

Do not report a vulnerability in a public issue. When the official repository
is established, use GitHub private vulnerability reporting or Security
Advisories. Until then, wait for a maintainer contact channel to be confirmed;
do not post exploit details, private captures, or personal data publicly.

Include the affected commit/version, Windows version, impact, and safe
reproduction steps. Redact device serials, credentials, and user paths.

The normal installer/update path verifies release checksums and signatures
according to its configured trust key. The experimental XAML bridge depends on
private Explorer internals and exact image/symbol checks; report suspected
identity-check bypasses, IPC issues, unsafe file replacement, or update
verification failures as security issues.
