# Project memory

## Product intent & audience

- Finance-focused web app with a Zoho Books integration module for pushing sales and purchase invoices.
- Menu structure includes Finance → Zoho Books Integration.
- Audience: business users managing invoice sync between the app and Zoho Books.
- Edge case (now addressed): invoices created directly in Zoho Books (before integration existed, or while connection was broken) lack a stored Zoho reference and previously stayed stuck as "Pending"; resolved via the "Mark as Already Pushed" feature.

## Brand personality & voice

- Utility/finance admin tooling; clarity and trustworthiness prioritized over novelty.
- Support-oriented tone when surfacing integration errors and recovery actions.

## Visual design & UX direction

- Built with Vite + React, Tailwind CSS, Lucide React icons.
- Admin/dashboard-style interface with menus and sub-menus.
- Integration status UI currently shows "Connected" based only on token existence, not validity — needs to reflect real OAuth state.
- Planned UX: explicit "Reconnect Zoho Books" button visible when tokens expire; status labels distinguish "Connected" vs "Reconnect Required".
- "Mark as Already Pushed" UX (shipped): check-mark row button on pending rows across all four tabs (Sales Invoices, Purchase Bills/THC, ATH Payment, BTH Payment), confirmation prompt before marking, admin-only visibility, multi-select "Mark Selected as Already Pushed" on Sales Invoices.

## Decisions, constraints & rationale

- Zoho Books integration uses OAuth2: access token + refresh token stored per connection.
- Access tokens expire; refresh tokens can be rejected by Zoho after expiry or app/secret/org changes.
- Existing invoice links preserved across reconnection; only non-pushed invoices retried.
- Reconnection should reuse the same Zoho account and organization currently linked.
- "Pushed vs pending" determined by stored Zoho reference fields: `lr_bill`/`warehouse_bill` use `zoho_invoice_id`; THC uses `zoho_sync_status`/`zoho_books_id`; ATH/BTH use their own sync-status columns.
- "Mark as Already Pushed" (user-confirmed): applies to all document types; no Zoho invoice number is captured — marked rows show "Marked manually" in the Zoho Invoice No. column; a DB migration added a "marked manually" flag so marked rows are distinguishable; marked rows appear in the "Recently Pushed" list; action is admin-only (gated via existing auth context); action never calls Zoho — purely local state change.
- Bill 29100230 was marked as pushed immediately as a one-off fix.
- Do not install additional UI/icon packages beyond Tailwind + lucide-react.

## Open questions & assumptions

- Whether a fresh OAuth authorization is acceptable as the token recovery path.
- User may later want to link real Zoho invoice numbers to manually marked bills (offered; not requested yet).
- Assumption: the backend stores tokens and performs invoice push; frontend manages connection status and triggers reconnect.
- Assumption: Zoho client ID/secret are configured server-side (credentials referenced, never stored in app memory or frontend).