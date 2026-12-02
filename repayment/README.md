# AVEN Repayment Manager

Mobile-first manual repayment tracker for Atharva and Siddhi.

## Files
- `index.html`: app UI
- `supabase-setup.sql`: schema, row-level security, private QR bucket, and 8 initial recipients

## One-time setup
1. Open the Supabase project `ifgmyqakaxjlqjdorrrs` → SQL Editor.
2. Paste and run `supabase-setup.sql`.
3. In Authentication → Users, invite/create these two accounts only:
   - atharvakale.co@gmail.com
   - siddhitijare77@gmail.com
4. In Authentication → URL Configuration, set the deployed app URL as Site URL and add it to Redirect URLs.
5. Deploy the `repayment` folder as a static site (Netlify publish directory: `repayment`).

Siddhi is the only account allowed by database policy to mark payments and upload QR images. Both approved accounts can read the dashboard. QR images are private and served using short-lived signed URLs.

Payments are not initiated or verified by this app. Siddhi must make each payment separately in her UPI app and then mark it paid manually. Do not place service-role keys, database passwords, UPI PINs, or bank credentials in this repository.
