# TaxSnap AI V2 — change log

## Fixed
- Fatal early script reference to `render`/`saveReceipt` that prevented the rest of the first script from running.
- Unsafe direct interpolation of receipt, trip and vault text into HTML.
- Broken localStorage parsing when stored JSON is malformed or not an array.
- Income dashboard reading the wrong storage key and missing dashboard refreshes.
- Inconsistent totals between original and converted receipt currencies (the app still uses indicative conversion assumptions; verify exchange rates).
- Corrected mileage rate handling by journey date: UK 55p/25p from 6 April 2026 and 45p/25p before; US 72.5¢ for Jan–Jun 2026 and 76¢ for Jul–Dec 2026.
- Removed fabricated OCR accuracy percentages and disabled unsupported tax estimate figures in the V2 interface.
- Bounded vault image and backup sizes to reduce browser localStorage quota failures.
- Vault upload accepting only JSON even though the input requested images.
- Backup omitted vault images; V2 backup includes vault images and validates before restore.
- Restore now rolls back storage writes if a quota/storage error occurs.
- Clear Receipts label and confirmation now describe its actual scope.
- Service worker did not populate an offline cache; V2 caches the local app shell and same-origin GET assets.
- Broken 2-byte icon asset and Android workflow that copied only `index.html`.

## Clarified rather than falsely advertised
- Supabase auth client setup is not cloud record sync.
- Static recordkeeping tips are not an AI service.
- Tax calculations are illustrative and not suitable for filing.
- Payment verification, HMRC/IRS filing and cloud image storage are not implemented.

## Still requires external configuration / independent validation
- Supabase tables, RLS policies, private Storage bucket and per-user cloud sync.
- Production-grade UK/US tax rules, personal circumstances and official annual rate updates.
- Verified billing provider integration and server-side webhooks.
- Real-device Android testing, store signing and release build.


## Official mileage-rate references reviewed on 24 November 2026
- HMRC: https://www.gov.uk/government/publications/rates-and-allowances-travel-mileage-and-fuel-allowances/travel-mileage-and-fuel-rates-and-allowances
- IRS: https://www.irs.gov/tax-professionals/standard-mileage-rates

- Removed remaining marketing copy that implied active AI assistance, paid subscriptions or HMRC/IRS MTD/API filing.
