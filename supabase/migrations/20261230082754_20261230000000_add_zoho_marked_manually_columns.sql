/*
# Add "Marked Manually" Flags for Zoho Books Integration

1. Plain-English Summary
- Some bills/invoices already exist in Zoho Books (created directly in Zoho before
  this integration, or pushed while the connection was broken), so the app has no
  stored Zoho invoice reference for them and they stay stuck as "Pending" forever.
- A new admin-only "Mark as Already Pushed" action records that such a record is
  already in Zoho Books WITHOUT pushing it again (which would create duplicates).
- These new boolean columns flag records that were marked manually, so the
  "Recently Pushed" list can label them "Marked manually" instead of showing a
  Zoho invoice number.

2. Modified Tables and Changes
- `lr_bill`: new column `zoho_marked_manually` (boolean, NOT NULL, default false).
- `warehouse_bill`: new column `zoho_marked_manually` (boolean, NOT NULL, default false).
- `thc_details`: new column `zoho_marked_manually` (boolean, NOT NULL, default false).

3. Security
- No RLS changes: the existing authenticated CRUD policies on these tables already
  govern the new columns. Updates are performed from the app by admin users only.

4. Important Notes
- Purely additive migration; no existing data is changed or lost.
- Marking a record sets its existing sync reference columns (for example
  `zoho_sync_status = 'synced'` on THC records) so it moves to the "Pushed" list
  and is excluded from future pushes; this migration only adds the flag columns.
*/

ALTER TABLE lr_bill
  ADD COLUMN IF NOT EXISTS zoho_marked_manually boolean NOT NULL DEFAULT false;

ALTER TABLE warehouse_bill
  ADD COLUMN IF NOT EXISTS zoho_marked_manually boolean NOT NULL DEFAULT false;

ALTER TABLE thc_details
  ADD COLUMN IF NOT EXISTS zoho_marked_manually boolean NOT NULL DEFAULT false;
