# Korea fishing content

The requested twenty location names are preserved as directories under
`public/area/KR/` and `public/area/KP/`. Each location uses `dawn.webp`,
`day.webp`, `dusk.webp` and `night.webp`, following the CaMau convention.
Scenes are 1664 x 936 WebP images (16:9). Each daytime master supplies the
fixed camera and landscape for three imagegen time-of-day edits. These are
generated landscape interpretations, not surveyed photographs. Coastal
locations use sea views; inland locations use river or reservoir views.
The casting rectangle is x=20-80%, y=55-73%, over open water.

`output/kr-kp/areas.json` contains representative map coordinates, existing
RIVERLANDS/LAKES/COASTAL zones, Asia/Seoul or Asia/Pyongyang timezones,
and scene paths. Existing depth, depth-tool and survival defaults are retained.
The current scene resolver consumes the four phase files without frontend edits.

`output/kr-kp/species-distribution.json` specifies 189 memberships across
41 species: 23 vault promotions and 18 existing shared species. Source UUIDs,
timestamps, names, information and gameplay values are preserved. Promotions
receive country tags, missing portrait paths and appropriate freshwater or
saltwater classification. Shared species retain their existing portraits and
receive each relevant country tag once. The backup also includes one unused
shared candidate, Culter alburnus, which the seed leaves unchanged.

The Han and Geum rosters use Coreoleuciscus splendidus; the Nakdong and Seomjin
rosters use C. aeruginos. Korean stumpy bullhead is limited to the Nakdong
catchment. The three KR reservoirs include documented introduced fish where
appropriate, including largemouth bass and Japanese white crucian carp.
The database's Goldfish record is Carassius auratus, representing the wild
crucian species here rather than an ornamental release. Crucian carp
(Carassius carassius) is not substituted for this species. River rosters
represent the named river and its connected catchment, including tributary
habitat; they are not point-specific catch inventories.

KP rosters distinguish the Yalu/Amnok, Tumen, Taedong and reservoir habitats.
Brachymystax tumensis and migratory masu/chum salmon occur in the Tumen roster.
The eastern Manchurian lake minnow is excluded from the western Amnok roster.
Changjinho has a deliberately small coldwater roster. Its reservoir-specific
occurrence is a regional habitat inference, as is part of the Taesongho and
Taedong allocation; a point-specific survey was not located. This content is a
representative game allocation, not a verified checklist for each shoreline.
Likewise coastal rosters cover the surrounding nearshore ecosystem and seasonal
visitors rather than guaranteeing shore catches. Encounter weights are game
design choices, not measured abundance.

The 23 missing portraits use full-body, left-facing realistic fish on true
transparent backgrounds. Files are placed under `public/fish/KR/` or
`public/fish/KP/` and referenced by `species.image`; a species shared by both
countries has one canonical portrait. WebP conversion preserves generated alpha.
Exact prompts, references and original PNG paths are retained in
`output/kr-kp/jobs/`. `import-assets.mjs` refuses overwrites unless explicitly
requested for a marked generated revision. `verify-assets.mjs` checks decoding,
dimensions, alpha, existing portrait paths and night/day luminance, and creates
contact sheets for visual inspection.

Fat greenling uses `Fat-greenling-v2.webp`, correcting spurious chin barbels
in the first draft. The original draft is preserved in `output/kr-kp/drafts/`
and its job is marked `draft: true`, so subsequent imports skip it.

Only project `qxgiisntmkiehpptjsud`, verified against `VITE_SUPABASE_URL`, is
used. The user explicitly authorized these content writes. Original source rows
and columns are in `output/kr-kp/database-backup.json`; relevant constraints,
RLS policies and catalog trigger definitions are in `database-metadata.json`.
No schema, RPC or RLS modifications are required. Catalog revision triggers
already invalidate the affected game catalogs.

The guarded transaction is `scripts/supabase/seed-kr-kp-content.sql`.
`output/kr-kp/validate-sql.mjs` runs it twice in PGlite with relevant constraints,
checking idempotence, exact source-field preservation and all memberships.
Apply the transaction only after all 103 requested WebP assets pass validation.

The transaction was applied successfully. Remote read-back verified all twenty
available areas, 23 promotions, eighteen shared country-tag updates, 189
memberships and every portrait path, with zero selected vault rows remaining.
`output/kr-kp/database-verification.json` retains the read-back; run
`verify-database.mjs` to compare it with the plan and original source fields.
All eighty scene images and 23 selected portraits passed asset validation
(28,643,748 bytes total). Both country contact sheets and the fish portraits
were visually reviewed. UTF-8 checks and `npm.cmd run build` passed.

Distribution references:

- [Tumen basin field and eDNA fish survey](https://www.mdpi.com/1424-2818/16/11/704)
- [Yalu fish resources assessment](https://iac.iacademic.info/nxtb/EN/10.11924/j.issn.1000-6850.casb2021-0097)
- [Soyang fish community survey](https://library.nih.go.kr/ncmiklib/elib/kom/articleDtl.do?pk_pb_seq=PB06219849)
- [Soyang Japanese smelt ecology](https://www.jales.org/articles/xml/GGAP/)
- [Korean reservoir fish surveys, including Chungju and Andong](https://www.codil.or.kr/filebank/original/RK/OTKWRK500014/OTKWRK500014.pdf)
- [Coreoleuciscus basin distributions](https://link.springer.com/content/pdf/10.1007/s13258-022-01243-y.pdf)
- [Korean river fish sampling](https://pmc.ncbi.nlm.nih.gov/articles/PMC10915262/)
- [West Sea islands fish diversity](https://doi.org/10.3390/ani15172613)
- [East Sea coastal fish resource study](https://www.mdpi.com/2073-4441/15/6/1146)
- [Fat greenling feeding ecology, Korean fisheries institute](https://www.e-kfas.org/Upload/files/kfas/24.%20705-713%2055.5.pdf)
- [Manchurian lake minnow distribution](https://www.fishbase.se/summary/Rhynchocypris-mantschurica)
