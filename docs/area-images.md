# Area scene images

`public/area/` stores WebP scenes (`dawn.webp`, `day.webp`, `dusk.webp`,
`night.webp`, and available weather variants). Keep scene directory names
unchanged when replacing images; `scene_path` identifies the directory.

`src/data/fishingSceneVariants.ts` resolves area scenes as WebP and keeps
PNG for scenes outside `/area/`. The day phase store reuses this resolver;
admin previews and fishing map cards also load `day.webp`.
Weather variants are registered against the existing `TpHCM` and `DaNang`
directories, with the base phase image as fallback.

To convert newly added PNG assets, run `node scripts/convert-area-webp.mjs`.
The script uses an installed Chromium browser (or `AREA_BROWSER`), encodes
WebP at quality 88% without resizing, checks that the saved image decodes
at the original dimensions and is smaller, then removes its source PNG.
Existing WebP destinations are never overwritten.
