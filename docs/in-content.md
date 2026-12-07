# India fishing content

The ten requested location names are preserved under `public/area/IN/`.
Each uses `dawn.webp`, `day.webp`, `dusk.webp`, and `night.webp` at
1664 x 936 (16:9), following the CaMau phase convention. Built-in imagegen
creates realistic shoreline interpretations; each daytime master fixes the
camera and landscape for three time-of-day edits. These are generated
interpretations, not photographs of surveyed access points. Casting is over
open water in x=20-80%, y=55-73%.

`output/in/areas.json` contains representative map coordinates, existing
RIVERLANDS/COASTAL/SWAMPLANDS zones, Asia/Kolkata timezones and scene paths.
Kali River means the Kali/Sharda on the Uttarakhand-Nepal border, rather
than the namesake river in Karnataka. Existing depth and survival defaults
are retained. The current scene resolver consumes the files without frontend
changes. Andaman and Lakshadweep use coastal saltwater scenery.

`output/in/species-distribution.json` defines 83 memberships across 35 species:
20 vault promotions and 15 existing shared species. Source UUIDs, timestamps,
names, information and gameplay values are preserved. Promotions receive
IN country tags, missing portrait paths, and appropriate habitat classification.
Indian mackerel and smalltooth emperor are saltwater fish; pearlspot is assigned
salt_water because this catalog has no separate brackish class. Shared species
retain their canonical portraits and receive IN once in their country tags.

Cauvery includes endemic hump-backed mahseer and introduced Deccan mahseer.
The source scientific name Tor remadeviae is retained; references often call
this species Tor remadevii. Himalayan western rivers use golden mahseer,
Tor tor, snowtrout and goonch, while Jia Bhoreli and Subansiri include copper
mahseer. Schizothorax plagiostomus is confined to the western Himalayan
rosters. Brahmaputra and Mahanadi combine major carps, catfish, featherback,
snakeheads and glassfish. Mrigal uses the canonical Cirrhinus cirrhosus record;
the separate vault record Cirrhinus mrigala is not promoted as a second fish.
Clown knifefish means the source Chitala chitala, not Chitala ornata.

Kerala combines brackish pearlspot and orange chromide with freshwater and
estuarine fish from the connected backwater system, including introduced
Mozambique tilapia. Coastal island rosters cover lagoons, reefs and adjacent
nearshore waters, with trevallies, snappers, groupers, emperors and mackerel.
River rosters cover the named river and connected catchment habitats rather
than a point-specific catch survey. Regional habitat inference supplements
location-specific sources. Encounter weights are game-design values and do
not measure biological abundance or guarantee a catch from the pictured bank.

Twenty missing portraits use one full-body left-facing realistic fish on true
alpha-transparent backgrounds under `public/fish/IN/`, referenced by
`species.image`. WebP conversion preserves generated alpha. Exact prompts,
reference paths and original PNG paths are retained in `output/in/jobs/`.
`import-assets.mjs` refuses overwrites. `verify-assets.mjs` checks decoding,
dimensions, alpha, existing portrait paths and night/day luminance and creates
scene and fish contact sheets. The image-generation tool is the built-in path.

Only project `qxgiisntmkiehpptjsud`, verified against `VITE_SUPABASE_URL`, is
used. The user explicitly authorized these content writes. Original source
rows and catalog trigger definitions are in `output/in/database-backup.json`;
schemas, constraints and RLS policies are in `database-metadata.json`.
No schema, RPC or RLS modifications are required. Existing catalog revision
triggers invalidate the affected game catalogs.

The guarded transaction is `scripts/supabase/seed-in-content.sql`.
`output/in/validate-sql.mjs` runs it twice in PGlite with relevant constraints,
checking idempotence, exact source-field preservation and all 83 memberships.
Apply only after all 60 requested WebP assets pass validation.

The transaction was applied successfully. Remote read-back verified ten
available areas, all twenty promotions and portrait paths, fifteen shared
country-tag updates, 83 memberships, exact source-field preservation and zero
selected vault rows remaining. `output/in/database-verification.json` retains
the read-back; `verify-database.mjs` compares it with the plan and backup.
All sixty WebP assets passed validation (16,474,886 bytes total). Both contact
sheets were visually reviewed; UTF-8 and JSON checks passed. The production
build passed, with existing Vite dynamic-import and Node deprecation warnings.

Distribution references:

- [Cauvery mahseer identification and distribution](https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0199328)
- [Cauvery native and introduced mahseer](https://threatenedtaxa.org/JoTT/article/view/6201)
- [Ramganga fish community survey](https://epubs.icar.org.in/index.php/IJAnS/article/view/98240)
- [Ramganga tributary conservation study](https://digitalrepository.wii.gov.in/items/956701de-88bf-4540-aa72-77fe37d85465)
- [Kali/Goriganga fisheries assessment](https://environmentclearance.nic.in/writereaddata/Online/TOR/0_0_24_Apr_2015_1312565501Annexure-Pre-feasibilityReport%28PFR%29File.pdf)
- [Jia Bhoroli mahseer field survey](https://arccjournals.com/journal/indian-journal-of-animal-research/B-5156)
- [Subansiri fish community field survey](https://www.threatenedtaxa.org/index.php/JoTT/article/download/5503/7291?inline=1)
- [Lower Subansiri basin fish checklist](https://www.scholarsresearchlibrary.com/articles/checklist-of-fishes-of-lower-subansiri-river-drainage-northeast-india.pdf)
- [Mahanadi fish checklist](https://epubs.icar.org.in/index.php/JIFA/article/view/138908)
- [Vembanad pearlspot survey](https://epubs.icar.org.in/index.php/IJF/article/view/69586)
- [Vembanad fish measurements, ICAR-CIFRI annual report](https://www.cifri.res.in/AR/Annual%20Report%202023.pdf)
- [Lakshadweep illustrated field handbook, ICAR-CMFRI](https://eprints.cmfri.org.in/15685/)
- [Andaman bluestripe snapper field study](https://epubs.icar.org.in/index.php/IJF/article/view/13168)
