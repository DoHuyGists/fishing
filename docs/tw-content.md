# Taiwan fishing content

The ten requested location names are preserved under `public/area/TW/`.
Each location uses `dawn.webp`, `day.webp`, `dusk.webp`, and `night.webp`
at 1664 x 936 (16:9), following the CaMau convention. A realistic daytime
master fixes the camera and landscape for three time-of-day image edits.
These are generated landscape interpretations, not surveyed fishing access
photographs. The casting rectangle is x=20-80%, y=55-73%, over open water.

`output/tw/areas.json` defines representative coordinates, Asia/Taipei time,
existing LAKES/RIVERLANDS/COASTAL zones and scene paths. The current resolver
in `src/data/fishingSceneVariants.ts` consumes these assets directly.
Penghu, Green Island, Orchid Island and Northeast Coast use saltwater scenery.
Feitsui is a fictional game fishing location; its real-world water protection
rules are independent of availability in the game.

`output/tw/species-distribution.json` defines 104 memberships across 43 species:
18 vault promotions and 25 existing shared species. Source IDs, timestamps,
information and gameplay fields are preserved. Promotions receive TW tags,
missing portrait paths and appropriate freshwater/saltwater classification.
Shared species retain their canonical portraits and receive TW once in their
country tags. The source catalog calls Girella punctata "Largescale blackfish";
scientific names resolve the identity even where common names differ.

Lake rosters combine carps, goldfish, sharpbelly, Culter alburnus and local
cyprinids. Zengwen includes introduced Wuchang bream. Feitsui includes native
Acrossocheilus paradoxus and Onychostoma barbatulum alongside introduced
carps. Spinibarbus hollandi is native to the south/east and introduced in
central/northern drainages. Tamsui covers both the estuary and connected
freshwater basin: its freshwater fish are not claimed to occupy the pictured
tidal bank. Opsariichthys evolans is confined to Tamsui; O. kaopingensis and
Candidia pingtungensis are confined to Gaoping. Rhinogobius candidianus is
assigned to Zhuoshui. River rosters include connected tributary/pool habitats.

Coastal rosters include rabbitfish, nibblers, sea chub, flagtail, sardinella,
seabream, silverbiddy and existing trevallies/groupers/snappers as appropriate
to rocky reefs, bays and adjacent nearshore waters. Regional habitat inference
supplements location-specific evidence. Encounter weights are game-design
values, not measured abundance or guarantees at the pictured shoreline.

Eighteen missing portraits use one full-body, left-facing realistic fish with
true alpha transparency under `public/fish/TW/`. Built-in imagegen creates
each asset separately. `output/tw/jobs/` records final prompts and PNG sources;
`import-assets.mjs` converts to optimized WebP while preserving alpha and
refuses to overwrite existing public assets. Portrait descriptions are stored
in `portrait-descriptions.json`.

Only project `qxgiisntmkiehpptjsud`, verified against `VITE_SUPABASE_URL`, is
used. The user explicitly authorized these content writes. Selected source
rows and catalog trigger definitions are backed up in
`output/tw/database-backup.json`; relevant schemas, constraints and RLS
policies are in `database-metadata.json`. No schema, RPC or RLS changes are
required. Existing catalog triggers update revisions for area/species writes.

The guarded transaction is `scripts/supabase/seed-tw-content.sql`.
`output/tw/validate-sql.mjs` runs it twice in PGlite with relevant constraints,
checking idempotence, source-field preservation and all 104 memberships.
Apply only after all 58 WebP assets pass validation. `verify-assets.mjs`
checks decoding, dimensions, alpha, shared portrait paths and night/day
brightness, and produces scene/fish contact sheets. `verify-database.mjs`
compares remote read-back with the plan and source backup.

The transaction was applied successfully. Remote read-back verified ten
available areas, all 18 promotions and their portrait paths, 25 shared TW tags,
104 memberships, exact source-field preservation and zero selected vault rows
remaining. Results are retained in `output/tw/database-verification.json`.
All 58 WebP assets passed validation (16,289,708 bytes total), including fish
alpha and clipping checks. Both contact sheets were visually reviewed. UTF-8
and JSON integrity checks passed. The production build passed with existing
Node deprecation and Vite dynamic-import warnings.

Distribution references:

- [Sun Moon Lake ecology and fish](https://www.sunmoonlake.gov.tw/guides/ArticlesFull?a=34)
- [Zengwen reservoir fish, Water Resources Agency](https://www.wra.gov.tw/epaper/Article_Detail.aspx?n=30173&s=8940)
- [Feitsui aquatic biodiversity monitoring](https://data.taipei/dataset/detail?id=9b488698-4b10-4976-aaa9-0348f71220f8)
- [Taiwan Fish Database occurrence records](https://fishdb.sinica.edu.tw/taxon/6102-fishdb/occurrence?page=17)
- [Rhinogobius candidianus, Zhuoshui occurrence](https://fishdb.sinica.edu.tw/muse/digi_object/f2a970b4d9ee12421c6f8b4c647757df)
- [Opsariichthys kaopingensis habitat and range](https://fishdb.sinica.edu.tw/mobi/species.php?id=395436)
- [Opsariichthys evolans northern distribution](https://fishdb.sinica.edu.tw/chi/species.php?id=395249)
- [Candidia pingtungensis Gaoping specimen, research table](https://pmc.ncbi.nlm.nih.gov/articles/PMC11462078/)
- [Spinibarbus hollandi native/introduced range](https://fishdb.sinica.edu.tw/taxon/381027-fishdb)
- [Mottled spinefoot range and habitat](https://fishdb.sinica.edu.tw/taxon/382614-fishdb)
- [Girella punctata range and habitat](https://fishdb.sinica.edu.tw/chi/species.php?id=381912)
- [Girella leonina specimen records](https://fishdb.sinica.edu.tw/taxon/381910-fishdb/specimen)
- [Kyphosus bigibbus Taiwan island distribution](https://fishdb.sinica.edu.tw/eng/species.php?id=381913)
