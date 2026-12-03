# Indonesia content

Completed on 2026-12-03: ten shoreline environments with four lighting phases
each, plus fifteen transparent fish portraits. All 55 WebP files total
15,981,556 bytes. Scene dimensions are 1664 x 936; portraits are 1536 x 1024.

The Supabase transaction was applied to project `qxgiisntmkiehpptjsud`.
Read-back verification passed for ten available areas, fifteen preserved vault
promotions, eighteen shared species, 97 memberships and all new image paths.
No selected source records remain in the vault. The original selected records
are retained in `database-backup.json`; the final read-back is retained in
`database-verification.json`.

Generation prompts, source paths and edit references are in `images.json`.
Review `area-contact-sheet.png` and `fish-contact-sheet.png` for asset previews.
The content plan is in `species-distribution.json` and the guarded, idempotent
seed is `../../scripts/supabase/seed-id-content.sql`.

Validation passed:

- `node output/id/verify-assets.mjs`: all 40 scenes and 15 alpha portraits.
- `node output/id/validate-sql.mjs`: actual seed applied twice in PGlite.
- `node output/id/verify-remote.mjs`: full source-field and membership checks.
- `npm.cmd run build`: production build.
