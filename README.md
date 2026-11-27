# TaxSnap AI V2

A local-first web app for receipt OCR, expense records, income entries, mileage logs, reports and backups.

## Run locally

Serve this folder over HTTP (for example `python -m http.server 8000`) and open `http://localhost:8000`. OCR and the optional Supabase authentication client load from third-party CDNs and require an internet connection.

## V2 reliability changes

- Fixed script initialization order: patches now run after their dependencies exist.
- Hardened localStorage parsing, numeric validation and HTML escaping for user-controlled fields.
- Reworked receipt, income, mileage and vault rendering and persistence.
- Added validated JSON backup/restore including vault images, with a 25 MB backup limit and rollback on storage failure.
- Added functioning same-origin app-shell caching for the service worker.
- Fixed the broken app icon and Android asset packaging workflow.
- Updated privacy and feature descriptions to match what this source actually implements.

## Important implementation limits

- Receipt, income, mileage and vault data are stored in this browser/device. Supabase email authentication setup does **not** sync those records to a database or upload images.
- The recordkeeping helper is static, not a connected AI model.
- Tax and mileage figures are planning estimates only. Verify applicable rates and personal circumstances with official guidance; this app is not a tax filing product.
- HMRC/IRS filing and payment/subscription verification are not implemented.
- Currency conversion uses the app's existing indicative conversion assumptions. Verify exchange rates before relying on converted totals.

## Supabase

Only use a Supabase publishable/anon key in the browser. Never expose a service-role key. To add real cloud sync, create and review the database schema, per-user Row Level Security policies, private storage bucket policies and deletion workflows first; then implement and test CRUD/sync for each record type.

## Android

GitHub Actions packages the full web asset set into a Capacitor Android project and builds a debug APK. A debug APK is for testing, not a Play Store release.


`taxsnap_main.dart` is retained from the supplied archive as a legacy prototype; the included GitHub Actions workflow builds the web app with Capacitor and does not compile that Dart file.

See `V2-CHANGELOG.md` for changes and `V2-TEST-REPORT.md` for what was and was not tested.
