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

## China content (2026-12-01)

`public/area/CN/` contains ten named scenes: Qiandao Lake, Wanfeng Lake,
Poyang Lake, Dongting Lake, Kanas Lake, Fuxian Lake, Danjiangkou Reservoir,
Heilongjiang River, Yarlung Tsangpo River, and Zhoushan Archipelago.
Each scene has `dawn.webp`, `day.webp`, `dusk.webp`, and `night.webp`,
encoded at 1664 x 936 (16:9). Time variants use the day scene as their
fixed-camera reference. These are generated illustrations of the locations.

The CN species promotion moves 23 vault records with their original UUIDs
and gameplay statistics. Their transparent fish portraits live in
`public/fish/CN/`; `species.image` uses `/fish/CN/<hyphenated-name>.webp`.
The four promoted marine species use `salt_water` rather than the vault's
generic `fresh_water` value. Existing shared portraits remain canonical.

The reviewed distribution plan in `output/cn/species-distribution.json`
contains 79 memberships and 28 distinct species (23 promoted, five shared).
Weights represent gameplay encounter choices, not measured abundance.
Tibetan snowtrout are restricted to Yarlung Tsangpo, marine species to
Zhoushan, and the northern cold-water assemblages to Kanas/Heilongjiang.
Areas use official civil time, `Asia/Shanghai`. Their casting boundary is
the central open-water rectangle, x=15-85%, y=45-80%; depth tools and
survival mode retain table defaults.

Remote status: user approval was received and all changes have been applied
and verified: 23 promoted species with image paths, ten available CN fishing
areas, 79 memberships, and CN location tags on five shared species.
The area insertion and distribution were committed together in one transaction.
The applied scripts are `promote-cn-species.sql`, `insert-cn-fishing-areas.sql`,
and `seed-cn-distribution.sql`, under `scripts/supabase/`.
Backups of original records are stored under `output/cn/`.

Distribution references:

- [Qiandao ecosystem observations](https://jlakes.alljournals.cn/hpkxen/article/html/20260406)
- [Dongting fish checklist](https://www.sciencedirect.com/org/science/article/pii/S1313298922003044)
- [Danjiangkou fish survey](https://pmc.ncbi.nlm.nih.gov/articles/PMC12877088/)
- [Kanas fauna in the UNESCO nomination](https://whc.unesco.org/uploads/nominations/1414.pdf)
- [Yarlung Zangbo species distributions](https://www.mdpi.com/1424-2818/14/12/1142)
- [Oryzias sinensis at Fuxian](https://fishbase.se/country/CountrySummary.php?ctry=China&genusname=Oryzias&id=43779&speciesname=sinensis&vc_code=156)
- [Zhoushan black seabream survey](https://www.frontiersin.org/journals/marine-science/articles/10.3389/fmars.2022.848950/full)
- [Zhoushan ichthyoplankton species records](https://d197for5662m48.cloudfront.net/documents/publicationstatus/127625/preprint_pdf/64ea2b8099186d75df33061e3a3bbcba.pdf)

Validate the saved CN assets with `node output/cn/verify-assets.mjs`.
The task-specific importer in the same directory converts generated PNG
sources to WebP, checks dimensions and fish alpha, and refuses overwrites.
