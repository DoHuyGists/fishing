# Cambodia content

Completed on 2026-12-03: ten shoreline environments, each with dawn/day/dusk/night
images at 1664 x 936, and thirteen transparent full-body fish portraits at
1536 x 1024. All 53 WebP assets total 14,712,066 bytes.

Saved assets are under `public/area/KH/` and `public/fish/KH/`. Built-in imagegen
prompts, original PNG paths and edit references are retained in `images.json`.
Preview `area-contact-sheet.png` and `fish-contact-sheet.png`.

The transaction in `scripts/supabase/seed-kh-content.sql` was applied to project
`qxgiisntmkiehpptjsud`. Read-back verification passed for ten available areas,
thirteen preserved vault promotions, twenty shared species, 97 memberships and
all image paths. No selected source rows remain in the vault. Original selected
rows and schema/policies are in `database-backup.json`; final read-back rows
are in `database-verification.json`. The roster is `species-distribution.json`.

Validation passed:

- `node output/kh/verify-assets.mjs`: 40 scenes, 13 true-alpha portraits and shared image paths.
- `node output/kh/validate-sql.mjs`: actual SQL applied twice in PGlite, preserving source fields.
- `node output/kh/verify-remote.mjs`: complete remote rows, area defaults and membership comparison.
- `npm.cmd run build`: production build.
