# Project memory

## Product intent & audience

- Finance-focused web app with a Zoho Books integration module for pushing sales and purchase invoices.
- Menu structure includes Finance → Zoho Books Integration.
- Audience: business users managing invoice sync between the app and Zoho Books.
- Known edge case: invoices created in Zoho directly (or pushed while connection was broken) exist in Zoho but the app has no stored Zoho invoice reference, so they stay stuck as "Pending" and can't be re-pushed without creating duplicates.

## Brand personality & voice

- Utility/finance admin tooling; clarity and trustworthiness prioritized over novelty.
- Support-oriented tone when surfacing integration errors and recovery actions.

## Visual design & UX direction

- Built with Vite + React, Tailwind CSS, Lucide React icons.
- Admin/dashboard-style interface with menus and sub-menus.
- Integration status UI currently shows "Connected" based only on token existence, not validity — needs to reflect real OAuth state.
- Planned UX: explicit "Reconnect Zoho Books" button visible when tokens expire; status labels distinguish "Connected" vs "Reconnect Required".
- Planned UX: "Mark as Already Pushed" action for bills that exist in Zoho but lack a stored Zoho invoice reference (may optionally accept a Zoho invoice number to link).

## Decisions, constraints & rationale

- Zoho Books integration uses OAuth2: access token + refresh token stored per connection.
- Access tokens expire; refresh tokens can be rejected by Zoho after expiry or app/secret/org changes.
- Existing invoice links should be preserved across reconnection; only non-pushed invoices retried.
- Reconnection should reuse the same Zoho account and organization currently linked.
- "Pushed vs pending" is determined solely by whether the app stored a Zoho invoice reference during push; bills created in Zoho by other means have no reference.
- Do not install additional UI/icon packages beyond Tailwind + lucide-react.

## Open questions & assumptions

- Mark-as-pushed feature (awaiting user answers): one-off fix vs general action; whether Zoho invoice number will be provided for linking; which document types (sales invoices, warehouse bills, purchase/THC payments); post-mark visibility in "Recently Pushed" vs hidden; permission level (admin-only suggested); whether the bill was created manually in Zoho or pushed during a broken-connection period.
- Whether a fresh OAuth authorization is acceptable as the token recovery path.
- Whether all historical invoice links must remain intact after reconnect.
- Assumption: the backend stores tokens and performs invoice push; frontend manages connection status and triggers reconnect.
- Assumption: Zoho client ID/secret are configured server-side (credentials referenced, never stored in app memory or frontend).