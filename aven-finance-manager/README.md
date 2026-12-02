# AVEN Finance Manager

Standalone, permanent finance ledger for AVEN's two founders.

- Atharva Kale — Founder
- Siddhi Tijare — Co-founder
- Equal administrator rights for both approved email accounts.

## What it tracks
Borrowed funds, repayments, supplier/manufacturer/printer bills and payments, company invoices and receipts, other income and expenses, contacts, due dates, references, notes, cash movement and outstanding payables/receivables. CSV export is included.

## Deploy / configure
1. In the AVEN Supabase project, open SQL Editor and run `supabase-setup.sql`.
2. In Supabase Authentication → Users, invite/create `atharvakale.co@gmail.com` and `siddhitijare77@gmail.com`.
3. In Authentication → URL Configuration, add the final deployed app URL to Site URL and Redirect URLs.
4. Deploy this folder as a static site. For Netlify, set publish directory to `aven-finance-manager` (no build command).
5. Keep the Supabase publishable key in the frontend only. Never put service-role keys, database passwords, UPI PINs or bank credentials in this repository.

## Accounting model
Each event records cash movement separately from payable/receivable movement. Borrowed money is a liability, not revenue. An invoice creates a receivable but does not count as cash until a receipt is recorded. A supplier bill creates a payable; a supplier payment reduces it. This is a practical tracking ledger, not audited accounting software or a bank balance feed.

## Security
Database row-level security allows only the two named founder emails. Both can create, read and edit shared contacts and ledger records. Other people are contacts only; no external logins are enabled.
