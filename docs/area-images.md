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

## Russia content (2026-12-01)

`public/area/RU/` contains the ten requested named locations. Each has
`dawn.webp`, `day.webp`, `dusk.webp`, and `night.webp` at 1664 x 936 (16:9).
These are generated photorealistic interpretations, with the same day image
used as the fixed-camera reference for each location's three time variants.
The central casting rectangle remains open water: x=15-85%, y=45-80%.

Ozernaya identifies the northeastern Kamchatka river draining toward the
Bering Sea, rather than the identically named river draining Kurile Lake.
Sedanka identifies the northwestern Kamchatka trout river. Coordinates are
representative fishing positions, not surveyed access points. Area-specific
civil timezones are stored in `fishing_areas.timezone`.

| Area | Timezone | Species |
| --- | --- | ---: |
| Lake Baikal | Asia/Irkutsk | 8 |
| Volga River | Europe/Samara | 10 |
| Volga Delta | Europe/Astrakhan | 11 |
| Ozernaya River | Asia/Kamchatka | 8 |
| Sedanka River | Asia/Kamchatka | 9 |
| Ponoy River | Europe/Moscow | 7 |
| Varzuga River | Europe/Moscow | 8 |
| Angara River | Asia/Irkutsk | 11 |
| Kavgolovskoye Lake | Europe/Moscow | 10 |
| Black Sea | Europe/Moscow | 7 |

The allocation in `output/ru/species-distribution.json` contains 89 memberships
and 43 distinct species: 25 promoted vault records and 18 existing shared
records. Weights are relative gameplay encounter choices, not measured
abundance. Baikal endemics, Kamchatka salmonids, western Russian river/lake
fish, and Black Sea marine fish are allocated to their appropriate habitats.
This is a representative game roster rather than an exhaustive fauna survey.

Promoted records retain their UUIDs and gameplay statistics. Their 25 new
transparent portraits are stored at `public/fish/RU/<hyphenated-name>.webp`;
`species.image` stores `/fish/RU/<hyphenated-name>.webp`. The vault's generic
`fresh_water` classification was corrected to `salt_water` for red mullet,
Mediterranean horse mackerel, round goby, golden grey mullet, and Black Sea
turbot. Shared species gained the RU location tag while preserving their
canonical portraits and all other fields. Depth tools, survival mode, and
depth settings retain existing table defaults.

Remote status: the user-requested changes were applied to verified project
`qxgiisntmkiehpptjsud` in one transaction using
`scripts/supabase/seed-ru-content.sql`. Verification confirmed ten available
areas, 25 promotions with valid paths, zero remaining selected vault records,
89 memberships, and no changes to preserved source fields. The transaction
also advances existing catalog revisions through the installed triggers.

Original records, allocation, image provenance, and verification reports are
under `output/ru/`. The complete promotion backup is
`promotion-source-backup.json`; shared originals are in
`shared-species-backup-20261201.json`. No frontend changes are required because
the existing scene resolver and catalog loading support these paths.

Validation: `node output/ru/validate-sql.mjs` exercises the actual seed twice
against local Postgres-compatible tables and checks idempotency, field
preservation, and every area membership/weight. Run
`node output/ru/verify-assets.mjs` to decode all 65 WebP assets, validate
scene dimensions, fish alpha, and night/day luminance, and regenerate the
two contact sheets. Generated alpha may peak at 252-254, so visible subject
validation accepts near-opaque alpha >=245 while requiring actual alpha-zero
background pixels. Imports preserve source files and refuse overwrites.

Distribution references used for the representative allocation:

- [Baikal littoral fish assemblages](https://livrepository.liverpool.ac.uk/3100275/1/ARA_2020_57_Revision%201_V0-1%20-copy.pdf)
- [Angara and Baikal fisheries](https://archive.artsrn.ualberta.ca/bhaparchive/bhaparchive.artsrn.ualberta.ca/images/uploads/pdfs/Losey_et_al_JICA.pdf)
- [VNIRO Volga Delta monitoring](https://vniro.ru/index.php/en/news-archive/river-monitoring-studies-in-the-delta-and-foredelta-of-the-volga-river-have-been-completed)
- [Northeastern Kamchatka Ozernaya basin](https://www.mdpi.com/1424-2818/16/9/592)
- [Sedanka river operator's species description](https://www.kamchatkatrophyhunts.com/fishing-trips/trout/)
- [Murmansk regional fishing guide](https://murmansk.travel/en/articles)
- [Varzuga sanctuary fauna](https://terskyrayon.gov-murman.ru/tourism/en/objects/attractions/natural-tourism-objects/national-biological-fisheries-sanctuary-varzugskiy/)
- [Kavgolovskoye local fishing roster](https://xn--80aaf4ape0b.xn--p1ai/entsiklopediya/vodoemy/kavgolovskoe-ozero)
- [Black Sea Commission coastal fish communities](https://www.blackseacommission.org/Downloads/KerchReport_compressed.pdf)
