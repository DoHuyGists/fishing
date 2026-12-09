# Area scene images

## Taiwan content (2026-12-09)

See [Taiwan fishing content](tw-content.md) for ten TW locations, four daily
phases, species allocation, transparent portraits, guarded seed and validation.
This batch defines 18 promotions, 25 shared species and 104 area memberships.

## India content (2026-12-07)

See [India fishing content](in-content.md) for ten IN locations, four phase
scenes, species allocation, portrait conventions, guarded seed and validation.
This batch defines 20 promotions, 15 shared species and 83 area memberships.

## Korea content (2026-12-07)

See [Korea fishing content](kr-kp-content.md) for the twenty KR/KP locations,
four phase scenes, species allocation, portrait conventions, guarded seed and
validation workflow. This batch defines 23 promotions, 18 shared species and
189 area memberships.

## Argentina content (2026-12-04)

The ten requested directories under `public/area/AR/` preserve the location
names and accents: Río Paraná, Río Limay, Río Chimehuín, Río Grande,
Lago Nahuel Huapi, Lago Strobel, Río Dulce, Esteros del Iberá,
Bahía San Blas and Mar del Plata. Each uses `dawn.webp`, `day.webp`,
`dusk.webp` and `night.webp` at 1664 x 936 (16:9), following CaMau.
Built-in imagegen creates realistic shoreline interpretations; each daytime
master fixes the camera and landscape for its three time-of-day edits.
These are generated interpretations, not photographs of surveyed access points.
The casting rectangle is x=20-80%, y=55-73%, over unobstructed water.

`output/ar/species-distribution.json` defines 75 memberships across 34 species:
23 vault promotions and 11 existing shared species. Promotions preserve source
UUIDs, timestamps, information and gameplay values. Only the country, missing
portrait and habitat classification change. Shared species keep their canonical
portraits, with AR appended once to their country tags. New full-body,
left-facing alpha-transparent WebP portraits are under `public/fish/AR/`.
Prompts and original PNG paths are retained in `output/ar/jobs/`.

Paraná and Iberá use Plata-basin fauna; Río Dulce uses its own warm river roster.
The northern Patagonian rivers and Nahuel Huapi combine introduced trout with
native perch, silverside and galaxias. Río Grande represents the freshwater
Tierra del Fuego river, including sea-run brown trout under the existing
`Sea trout` record (`Salmo trutta`). Lago Strobel deliberately has only rainbow
trout; species diversity elsewhere does not justify inventing lake fauna.
The two Atlantic coasts use coastal croaker, weakfish, silversides, flatfish,
mullet, bluefish and smoothhound, with porgy and sandperch at Mar del Plata.
Coastal lists represent the surrounding coastal ecosystem, including adjacent
deeper habitat, rather than a guarantee that every fish is caught at the pictured
shore. Encounter weights are game design values, not measured abundance.
Regional habitat inference supplements location-specific sources.

Scientific names resolve misleading vault names: Argentine boga is
`Megaleporinus obtusidens`, not the unrelated record `Boga` (`Haemulon vittatum`).
Pescadilla uses the source name `Stripped weakfish` (`Cynoscion guatucupa`).
`Argentine seabass` (`Acanthistius brasilianus`) is excluded rather than confused
with the temperate Argentine mero (`Acanthistius patachonicus`).
No brackish-water classification exists; coastal/estuarine species use
`salt_water`. Areas use representative map coordinates, regional Argentina
timezones and existing zone/depth/survival defaults. The current scene resolver
and catalog revision triggers consume the content without frontend changes.

Only Supabase project `qxgiisntmkiehpptjsud`, verified against
`VITE_SUPABASE_URL`, is used. The user's request explicitly authorizes these
content writes. Relevant schema, constraints and RLS policies are retained in
`output/ar/database-metadata.json`; selected source rows and affected trigger
definitions are retained in `output/ar/database-backup.json`.
No schema or RLS changes are needed.

The guarded transaction is `scripts/supabase/seed-ar-content.sql`. It passed
two local PGlite runs, including idempotence, exact source-field preservation
and membership checks. The remote transaction was applied successfully;
read-back confirmed ten available areas, all 23 promotions and portrait paths,
11 shared country tags, 75 memberships and zero selected vault rows remaining.
Results are retained in `output/ar/database-verification.json`.
All 63 WebP assets passed decoding, dimensions, alpha, shared-portrait and
night/day luminance checks (19,577,978 bytes total). Both contact sheets were
visually reviewed. UTF-8 integrity checks and the production build passed.

Distribution references:

- [Nahuel Huapi native fish identification](https://www.nahuelhuapi.gov.ar/img/mapa_folletos/Vertebrados.pdf)
- [Nahuel Huapi species of special value](https://nahuelhuapi.gov.ar/wp-content/uploads/2024/02/EVES-ACTUALIZADA.pdf)
- [Iberá provincial park fauna](https://parqueibera.corrientes.gob.ar/home/la-riqueza-de-la-vida-silvestre)
- [Iberá tourism chamber fish fauna](https://www.camaraturismoibera.com.ar/Flora-Fauna)
- [Río Dulce wetland management plan](https://repositorio.21.edu.ar/server/api/core/bitstreams/8289adb9-6470-4e16-b729-4a4f399d893a/content)
- [CONICET Bahía San Blas management plan](https://ostras.iado-conicet.gob.ar/publicaciones/PropuestadePlandeManejoRNUMBahaSanBlas.pdf)
- [Lago Strobel firsthand fishery description](https://philrowleyflyfishing.com/2023/10/02/lago-strobel-first-impressions/)

## South Africa content (2026-12-04)

The ten requested directories under `public/area/ZA/` are Breede River,
Orange River, Vaal River, Pongolapoort Dam, Sodwana Bay, St. Lucia Estuary,
Sterkfontein Dam, Aliwal Shoal, Cape Point and Wild Coast. Each scene uses
`dawn.webp`, `day.webp`, `dusk.webp`, and `night.webp` at 1664 x 936 (16:9),
following CaMau's phase convention. Built-in imagegen creates realistic
shoreline interpretations; each day master fixes the camera and landscape
for its three lighting edits. These are generated interpretations, not
photographs of surveyed access points. The casting rectangle is x=20-80%,
y=55-73%, over unobstructed water.

`output/za/species-distribution.json` defines 71 memberships across 32 species:
23 vault promotions and nine existing shared species. All 23 promoted species
have missing portraits and receive full-body, left-facing alpha-transparent
WebP portraits under `public/fish/ZA/`. Source UUIDs, timestamps, information,
names and gameplay fields are preserved. Only country, portrait path and
habitat type are set for promotions. Shared species keep their canonical
portraits and receive ZA once in their country tags.

The five freshwater scenes use separate river/reservoir rosters. Breede River
represents its freshwater catchment, including tributary redfin habitat;
it does not use the estuarine kob/grunter roster. Orange, Vaal and Sterkfontein
include Orange-Vaal yellowfish and mudfish. Pongolapoort uses tigerfish,
Mozambique tilapia, redbreast tilapia and sharptooth catfish. Coastal rosters
distinguish subtropical KwaZulu-Natal from the temperate Cape and Wild Coast.
Aliwal Shoal represents the wider nearshore/offshore ecosystem as viewed from
shore. St. Lucia represents an open, connected estuary phase. Its mixed roster
includes Mozambique tilapia; salinity and mouth state affect real occurrence.
Encounter weights are game design choices, not measured local abundance.
Regional habitat inference is used where a point-specific survey is absent.

Scientific names resolve misleading vault common names: `Tiger fish` is
`Hydrocynus vittatus`, `Japanese meagre` is South Africa's dusky kob
(`Argyrosomus japonicus`), `Leerfish` is garrick (`Lichia amia`),
`Smallspotted grunter` is `Pomadasys commersonnii`, and `North African catfish`
is sharptooth catfish (`Clarias gariepinus`). The unrelated vault records named
`Garrick`, `Tigerfish`, `Dusky kob` and `Spotted grunter` are excluded.

All ten areas use Africa/Johannesburg, representative map coordinates,
existing RIVERLANDS/LAKES/COASTAL zones and existing depth/survival defaults.
The existing scene resolver consumes these phase files without frontend changes.

The guarded, idempotent transaction is `scripts/supabase/seed-za-content.sql`.
Only project `qxgiisntmkiehpptjsud`, verified against VITE_SUPABASE_URL, is used.
The user explicitly requested these content writes. Source records, columns
and policies are in `output/za/database-backup.json`; constraints, catalog
revision triggers and their function definitions are in `database-metadata.json`.
No schema or RLS changes are needed. The actual SQL passed two local PGlite
runs with the relevant constraints, preserving source fields and memberships.
The transaction was applied successfully and read-back verification confirmed
ten available areas, all 23 preserved promotions and image paths, nine shared
species country tags, 71 memberships and zero selected vault rows remaining.
Results are retained in `output/za/database-verification.json`.

Prompts, edit references and original PNG paths are retained in
`output/za/images.json` and `output/za/jobs/`. By default the importer refuses
overwrites; an explicit flag can replace this task's marked generated revisions.
It preserves generated alpha and leaves original PNGs in place. Asset validation
checks WebP decoding, dimensions, alpha, shared-image paths and night/day
luminance and creates contact sheets for visual review.
The initial mudfish portrait failed alpha validation and was extracted again
with imagegen. Hottentot, white musselcracker and snoek portraits received
species-marking corrections before final validation. Both contact sheets were
visually reviewed. All 63 WebP files passed validation (20,528,094 bytes total),
UTF-8 integrity checks passed, and the production build succeeded.

Distribution references:

- [DFFE inland fisheries assessment, including Pongolapoort](https://www.dffe.gov.za/sites/default/files/reports/research/fisheries/inlandfisheriesicontribution_rurallivelihoods2021.pdf)
- [FOSAF Orange-Vaal yellowfish distribution](https://www.fosaf.org.za/guide-yellowfish.php/report-lower-vaal.php)
- [FOSAF Sterkfontein species](https://www.fosaf.org.za/GuideToSterkfontein.php)
- [Two Oceans Aquarium Breede redfin](https://www.aquarium.co.za/animals/breede-river-redfin)
- [St. Lucia fishery assessment](https://www.tandfonline.com/doi/pdf/10.2989/025776102784528330)
- [SAAMBR fish identification sheets](https://saambr.org.za/fish-fact-sheets/)
- [CapeNature coastal and reef fish assemblages](https://www.capenature.co.za/uploads/files/protected-area-management-plans/GOUKAMMA-NATURE-RESERVE-PAMP.pdf)
- [Two Oceans Aquarium white stumpnose](https://www.aquarium.co.za/animals/white-stumpnose)
- [Two Oceans Aquarium hottentot appearance](https://www.aquarium.co.za/animals/hottentot)
- [Two Oceans Aquarium white musselcracker](https://www.aquarium.co.za/animals/white-musselcracker)
- [EU species registry snoek morphology](https://fish-commercial-names.ec.europa.eu/fish-names/species/thyrsites-atun_en)

## Cambodia content (2026-12-03)

The exact ten requested location names are under `public/area/KH/`: Tonle Sap
Lake, Mekong River, Koh Rong Archipelago, Sekong River, Sesan River, Srepok
River, Koh Sdach Archipelago, Kep Coast, Kampot River and Tatai River.
Each uses `dawn.webp`, `day.webp`, `dusk.webp`, `night.webp` at 1664 x 936
(16:9), following CaMau's phase convention. Built-in imagegen creates realistic
shoreline interpretations. The day master fixes camera and landscape geometry
for the three lighting edits. The central casting rectangle is x=20-80%,
y=55-73%, over unobstructed water. These are generated interpretations rather
than photographs of surveyed fishing access points.

`output/kh/species-distribution.json` specifies 97 memberships across 33 species:
13 vault promotions and 20 existing shared species. Eight promotions are
freshwater fish and five are coastal or estuarine fish. All 13 source portraits
were missing; new left-facing full-body alpha-transparent WebP portraits go
under `public/fish/KH/`, referenced by `species.image`. Shared species retain
their canonical portraits and receive KH once in their country tags.
Source UUIDs, timestamps, information and gameplay values are preserved.

Tonle Sap uses floodplain and lake fauna, while the northeastern rivers use
Mekong and 3S river fauna. Kampot and Tatai depict lower tidal reaches and
use estuarine rosters; their lists should not be interpreted as upper-river
freshwater inventories. Spotted scat and spotted archerfish use `salt_water`
to match these estuarine viewpoints; no brackish-water enum exists. The three
island/coastal viewpoints use Cambodian Gulf of Thailand fauna. Encounter
weights are game design values rather than measured abundance. Rosters are
representative, with distribution inferred at habitat and regional scale.
All ten areas use Asia/Phnom_Penh and existing zone/depth/survival defaults.
The existing scene resolver automatically uses the four phase files.

The guarded transaction is `scripts/supabase/seed-kh-content.sql`. Relevant
schema, constraints, RLS policies, catalog revision triggers and selected
source records are retained in `output/kh/database-backup.json`. Only project
`qxgiisntmkiehpptjsud`, verified against VITE_SUPABASE_URL, is used. The user
explicitly requested these content writes. No schema or RLS changes are made.
Prompts and source images are retained in `output/kh/`; WebP conversion
preserves generated alpha and leaves original PNGs in place.

Completed validation: all 53 WebP assets passed decoding, dimensions, alpha,
night/day luminance and shared-image checks (14,712,066 bytes total). Both
contact sheets were visually reviewed. The actual SQL passed two PGlite runs.
The remote transaction was applied successfully and read-back matched all ten
areas, thirteen preserved promotions, twenty shared species and 97 memberships;
zero selected vault rows remain. Results are in
`output/kh/database-verification.json`. The production build passed.

Distribution references:

- [Cambodian Fisheries Administration species and habitat lists](https://fia.maff.gov.kh/storage/publications/01HYMA724FBB79BDA4GNXR2ZG7.pdf)
- [Mekong River Commission fisheries and 3S coverage](https://www.mrcmekong.org/fisheries/)
- [MRC riverine fish distribution and ecology](https://www.mrcmekong.org/?document_id=01BMXYOABQQBR5FY7EAZFZRXEKJEP6NRZM&download_document=1&name=Distribution-and-Ecology-of-Some-Important-Riverine-Fish-Species-of-the-Mekong-River-Basin.pdf)
- [Cambodian Fisheries Administration marine catch monitoring](https://serv.maff.gov.kh/parse/files/maff/6eeaa2c31e479f085e91edcfd1d16ede_1725443631.pdf)
- [Cambodian fisheries catch records for mud carp and Mystus](https://serv.maff.gov.kh/parse/files/maff/a17b9c782878033d839d8001bd67f97f_1725961959.pdf)
- [Cambodian estuarine fish survey, Cambodian Journal of Natural History](https://rupp.edu.kh/cjnh/journal/CJNH-2019-1/CJNH%202019%281%29%20Neal%20et%20al.%2C%20p7-23_fp1.pdf)

## Indonesia content (2026-12-03)

The exact requested location names under `public/area/ID/` are Raja Ampat,
Komodo Archipelago, Bali Strait, Mentawai Islands, Wakatobi, Halmahera,
Lake Toba, Mahakam River, Kapuas River, and Alor Archipelago.
Each uses `dawn.webp`, `day.webp`, `dusk.webp` and `night.webp` at
1664 x 936 (16:9), following CaMau's phase convention. These are generated
photorealistic interpretations, viewed from a standing shoreline camera.
The day master is the fixed geometry reference for the other three phases.
The central casting rectangle is x=20-80%, y=55-73%.

`output/id/species-distribution.json` specifies 97 memberships across
33 species: 15 vault promotions and 18 existing shared species. Nine new
marine species use `salt_water`; six freshwater species use `fresh_water`.
Promotions preserve source UUIDs, timestamps, information and gameplay fields;
only country, missing portrait and habitat type change. Shared species retain
their existing canonical portraits, with ID appended once to country tags.
Fifteen missing portraits are generated as true alpha-transparent WebP files
under `public/fish/ID/`, full body facing left, with paths in `species.image`.
The portrait layout follows `public/fish/VN/Carp.webp`.

Seven coastal rosters represent tropical reef and channel fauna; occasional
tuna represent the wider archipelago ecosystem. Lake Toba uses documented
lake fauna, including introduced tilapia and carp. The Mahakam and Kapuas
rosters use freshwater Bornean river and connected floodplain fauna.
`Common bluestripe snapper` is `Lutjanus kasmira`; the similarly named
vault record `Bluestriped snapper` (`Lutjanus notatus`) is excluded.
`Indonesian snakehead` is the existing `Channa micropeltes` record.
Encounter weights are game design choices, not measured abundance.
The lists are representative rather than exhaustive inventories.

Coordinates are representative viewpoints rather than surveyed access points.
Bali Strait is viewed from western Bali and uses Asia/Makassar. Sumatra
uses Asia/Jakarta; Kapuas uses Asia/Pontianak; Mahakam, Komodo, Wakatobi
and Alor use Asia/Makassar; Raja Ampat and Halmahera use Asia/Jayapura.
Areas use existing COASTAL, LAKES and RIVERLANDS zones and existing depth
and survival defaults. The current scene resolver consumes phase WebP
files automatically; no frontend code changes are required.

Database seed: `scripts/supabase/seed-id-content.sql`. Only project
`qxgiisntmkiehpptjsud` is used, verified against VITE_SUPABASE_URL.
The user's request explicitly authorizes the content writes. Relevant schema,
constraints, RLS policies, triggers, revision function and complete selected
source rows are backed up in `output/id/database-backup.json`.
No schema or policy changes are needed. The seed uses one guarded transaction,
verifies field preservation before removing source vault records, and is
idempotent. The actual SQL passed two local PGlite runs.

Built-in imagegen prompts, original PNG paths and edit references are retained
in `output/id/day-images.json`, `output/id/jobs/` and the final image manifest.
The importer preserves original sources, encodes WebP at quality 0.9 and
refuses overwrites. Asset validation checks decoding, dimensions, alpha,
night/day luminance and canonical shared portraits, and creates contact sheets.
Remote verification compares every preserved source field and membership.

The remote transaction was applied successfully on 2026-12-03. Read-back
verification passed for all ten available areas, fifteen preserved promotions,
eighteen shared species, 97 memberships and image paths, with zero selected
vault rows remaining. Results are in `output/id/database-verification.json`.
All 55 WebP assets passed validation (15,981,556 bytes total), and both contact
sheets were visually reviewed. The production build passed.

Distribution references:

- [Lake Toba fauna, Indonesian inland fisheries research](https://www.ppbri.or.id/14/Buku%20Danau%20Toba.pdf)
- [Lake Toba, International Lake Environment Committee](https://wldb.ilec.or.jp/Display/html/3527)
- [Mahakam and Kapuas catfish samples, Gadjah Mada University](https://etd.repository.ugm.ac.id/penelitian/detail/187558)
- [Bornean Hampala revision, Raffles Bulletin of Zoology](https://lkcnhm.nus.edu.sg/wp-content/uploads/sites/11/2025/06/RBZ-2025-0018.pdf)
- [Kapuas Hulu fauna, district tourism working group and WWF](https://wwfeu.awsassets.panda.org/downloads/travel_guide_ecotourism_kapuas_hulu.pdf)
- [Indonesian fisheries species identification, The Nature Conservancy](https://www.nature.org/content/dam/tnc/nature/en/documents/TNC_FishID.pdf)
- [Common bluestripe snapper Indonesian records, FishBase](https://www.fishbase.se/country/CountrySummary.php?ctry=Indonesia&genusname=Lutjanus&id=170&speciesname=kasmira&vc_code=360)


## Australia content (2026-12-03)

The ten requested directories in `public/area/AU/` use the exact location
names: Great Barrier Reef, Ningaloo Coast, Murray River, Lake Argyle,
Daintree River, Port Phillip Bay, Moreton Bay, Gippsland Lakes, Fitzroy River,
and Macquarie Harbour. Each has `dawn.webp`, `day.webp`, `dusk.webp`, and
`night.webp` at 1664 x 936 (16:9), following the CaMau phase names.
They are generated photorealistic shoreline interpretations. Each day image
is the fixed-camera reference for the other three phases. The casting
rectangle is x=20-80%, y=55-73%, inside open water.

`output/au/species-distribution.json` specifies 74 memberships and 35 distinct
species: 27 vault promotions and eight existing shared species. Promotions
preserve their UUIDs, timestamps, information and gameplay values; only
location, missing image path and the generic vault fish-type classification
are set for Australia. Seventeen marine/estuarine promotions use `salt_water`;
the ten freshwater/euryhaline species retain `fresh_water`. There is no
brackish-water enum, so fish type describes the main ecological grouping.
All 27 promoted records had no image. Their new alpha-transparent portraits
are saved to `public/fish/AU/<hyphenated-name>.webp` and referenced by
`species.image`. Shared species retain all fields and canonical portraits,
with AU appended once to their existing country tags.

The roster varies by habitat. Tropical reef assemblages are restricted to
Great Barrier Reef and Ningaloo; Murray River uses Murray-Darling freshwater
fish and established introduced carp, redfin and goldfish. Lake Argyle uses
silver cobbler, western sooty grunter (`Hephaestus jenkinsi`), barred grunter,
sleepy cod and rare barramundi. The vault's `Silver seabream` is snapper
(`Pagrus auratus`), and `Leopard coralgrouper` is common coral trout
(`Plectropomus leopardus`); their original catalog names are preserved.
Fitzroy River represents the tidal Queensland river near Rockhampton,
rather than the Kimberley river of the same name. Macquarie Harbour uses
Australian salmon, sea trout, escaped Atlantic salmon, mullet and eel.
Silver perch is included as local fauna; weights are game encounter choices,
not measured abundance or permission to target/retain protected fish.
The roster is representative rather than an exhaustive species inventory.

Coordinates identify representative viewpoints, not surveyed access points.
Civil timezones follow Queensland, Western Australia, Victoria, New South
Wales and Tasmania as appropriate. Existing table defaults are retained for
depth tools, maximum depth and survival mode. Areas are available.
The existing scene resolver automatically selects phase WebP files, so no
frontend code changes are required.

Database transaction: `scripts/supabase/seed-au-content.sql`, targeting only
project `qxgiisntmkiehpptjsud`, verified against `VITE_SUPABASE_URL`.
The user's request explicitly authorizes these content changes. The source
records, relevant columns, constraints, policies and triggers are backed up
in `output/au/database-backup.json`. No schema or RLS changes are needed;
existing catalog revision triggers invalidate the catalog cache.
Remote status: applied and verified in one transaction. Read-back checks
confirm ten available areas, all 27 promotions and image paths, eight shared
species country tags, 74 memberships and zero selected vault rows remaining.
Every preserved field was compared against the source backup.

Validation: `node output/au/validate-sql.mjs` runs the actual SQL twice in
PGlite and checks idempotency, field preservation and all membership weights.
`node output/au/verify-assets.mjs` decodes every WebP, checks scene dimensions,
fish alpha and night/day luminance, and produces area/fish contact sheets.
`node output/au/verify-remote.mjs` checks the saved post-apply snapshot.
Built-in imagegen prompts, PNG source paths, references and WebP destinations
are preserved in `output/au/images.json` and per-job provenance files.
The importer converts at WebP quality 0.9, preserves original PNG sources,
and refuses overwrites; `--resume` skips already imported files. All 67 assets
passed validation, totaling 20,292,630 bytes. The build check passed.

Distribution references:

- [Murray River fauna, Victorian Fisheries Authority](https://vfa.vic.gov.au/recreational-fishing/fishing-locations/inland-angling-guide/special-articles/the-murray-river)
- [Port Phillip target species, Victorian Fisheries Authority](https://vfa.vic.gov.au/recreational-fishing/victorias-top-fishing-destinations/port-phillip/what-to-catch-port-phillip)
- [Gippsland Lakes, Victorian Fisheries Authority](https://vfa.vic.gov.au/recreational-fishing/victorias-top-fishing-destinations/east-gippsland/where-to-fish-east-gippsland/gippsland-lakes)
- [Lake Argyle ecological character, Australian Government](https://www.dcceew.gov.au/sites/default/files/documents/32-ecd.pdf)
- [Ningaloo species, Shire of Exmouth Ningaloo Centre](https://www.ningaloocentre.com.au/visitor-centre/things-to-do-see/fishing.aspx)
- [Daintree river estuary, local fishing operator](https://daintreefishing.com.au/river-fishing-share-charters/)
- [Moreton Bay tagging data, Suntag](https://suntag.org.au/wp-content/uploads/2025/12/Moreton-Bay-estuaries-June-2025.pdf)
- [Fitzroy River species, Rockhampton Regional Council](https://www.explorerockhampton.com.au/Explore/Fishing-the-Fitzroy/What-to-catch)
- [Macquarie Harbour fauna, Fishing Tasmania](https://fishing.tas.gov.au/recreational-fishing/fishing-tips/hot-fishing-spots/macquarie-harbour)


## Greenland content (2026-12-03)

`public/area/GL/` contains Erfalik River, Kangia River, Ilulissat Icefjord,
Nuup Kangerlua, Sisimiut Fjords, Eqaluit River, Kangerlussuaq Fjord,
Narsarsuaq Fjords, Disko Bay, and Tasermiut Fjord. Each directory has
`dawn.webp`, `day.webp`, `dusk.webp`, and `night.webp` at 1664 x 936 (16:9).
These are generated photorealistic interpretations with a standing shoreline
viewpoint. The day image is the reference for all three lighting variants.
The open-water casting rectangle is x=15-85%, y=55-80%.

The allocation in `output/gl/species-distribution.json` contains 66 memberships
and 14 distinct species, all promoted from the vault with their original UUIDs,
timestamps and gameplay fields. Twelve marine species have the vault's generic
`fresh_water` classification corrected to `salt_water`. Arctic char and
three-spined stickleback retain `fresh_water` and populate the three river
scenes. Anadromous char and stickleback also occur in selected coastal scenes.
Atlantic salmon is excluded because the selected rivers do not represent the
Kapisillit population. Fjord assemblages vary by habitat, with polar cod and
Greenland shark concentrated around Ilulissat/Disko, and Atlantic halibut and
golden redfish in southern fjords. This is a representative game roster;
deep-water species represent the broader fjord ecosystem rather than measured
shore-angling catches. Encounter weights are gameplay choices, not abundance.

All 14 new portraits are real alpha-transparent WebP files at 1536 x 1024 in
`public/fish/GL/`; `species.image` stores `/fish/GL/<hyphenated-name>.webp`.
Areas use `America/Nuuk` and representative map coordinates, not surveyed
access points. Eqaluit represents a southern Greenland char river; Kangia
River represents the western Greenland char-fishing river, separately from
the identically named Ilulissat icefjord. Area depth tools, maximum depth,
and survival mode retain table defaults. The ten areas are available.

Remote status: applied and verified on project `qxgiisntmkiehpptjsud`, matched
to `VITE_SUPABASE_URL`, in one transaction using
`scripts/supabase/seed-gl-content.sql`. Verification confirms ten areas,
14 promotions and image paths, 66 memberships and no selected vault rows.
Complete source fields were compared against `output/gl/database-backup.json`.
Run `node output/gl/verify-remote.mjs` against the saved verification snapshot.
The existing catalog revision triggers handle cache invalidation.

Validation: `node output/gl/validate-sql.mjs` runs the actual seed twice in
PGlite and checks idempotency, field preservation and all membership weights.
`node output/gl/verify-assets.mjs` decodes all 54 assets, validates dimensions,
fish alpha and night/day luminance, and produces area/fish contact sheets.
All assets passed; their total size is 14,005,878 bytes. `npm.cmd run build`
passed. Exact built-in generation prompts, reference paths and source/output
provenance are in `output/gl/images.json`. The importer preserves generated sources
and refuses to overwrite existing assets. No frontend changes were required.

Distribution references:

- [Greenland fish overview, Visit Greenland](https://visitgreenland.com/articles/fish/)
- [Ilulissat icefjord ecosystem, GEUS](https://eng.geus.dk/explore-geology/learning-about-geology/explore-ilulissat-icefjord/the-nutrient-rich-icefjord/)
- [Western Greenland sensitivity atlas, Aarhus University](https://ecos.au.dk/fileadmin/ecos/Temasider/WestGrenlandSensitivityAtlas_62-68_Chapter1-8.pdf)
- [Southern Greenland freshwater and marine fauna, Nalunaq EIA](https://naalakkersuisut.gl/-/media/horinger/2024/01/0501_nalunaq_guldmineprojekt/endeligt-materiale/3---vvm-eng.pdf)
- [Greenland halibut, Greenland Institute of Natural Resources](https://natur.gl/arter/the-greenland-halibut/?lang=en)
- [Wolffish distribution, Fisheries and Oceans Canada](https://www.canada.ca/en/environment-climate-change/services/species-risk-public-registry/recovery/wolffish-northern-spotted-atlantic-strategy-management-plan-2020.html)

## Canada content (2026-12-02)

`public/area/CA/` uses the ten requested location names as directory names:
Great Bear Lake, Great Slave Lake, Lake of the Woods, Lake Nipigon, Lake
Simcoe, Campbell River, Skeena River, Fraser River, Miramichi River, and
St. Lawrence River. Each scene uses `dawn.webp`, `day.webp`, `dusk.webp`,
and `night.webp` at 1664 x 936 (16:9). These are generated photorealistic
interpretations; the day image is the fixed-camera reference for the other
three phases. The casting rectangle is x=15-85%, y=55-80%, keeping the
opposite bank outside the casting region even in the narrower river scenes.

The representative allocation in `output/ca/species-distribution.json`
contains 110 memberships and 46 distinct species: 15 vault promotions and
31 existing shared species. This is a game roster rather than an exhaustive
fauna inventory. Encounter weights are gameplay choices, not measured
abundance. Northern lakes use cold-water assemblages, Pacific salmonids
are restricted to western rivers, and Atlantic salmon/striped bass to
Miramichi. St. Lawrence represents the freshwater Thousand Islands reach.
Coordinates are representative viewpoints rather than surveyed access points.

Promotions preserve original UUIDs and all gameplay fields. Their 15 new
transparent portraits use `public/fish/CA/<hyphenated-name>.webp`, with
matching `species.image` paths. Shared species retain canonical portraits
and gain a CA location tag. Area timezones follow local civil time; depth
tools, survival mode, and depth settings retain table defaults.

The transaction is `scripts/supabase/seed-ca-content.sql`, targeting verified
project `qxgiisntmkiehpptjsud`. Original promotion and shared records are
backed up under `output/ca/`. Run `node output/ca/validate-sql.mjs` to check
the actual seed twice, including source-field preservation, memberships,
and idempotency. `node output/ca/verify-assets.mjs` checks decoded WebP
dimensions, fish alpha, night/day luminance, and produces contact sheets.
The importer preserves generated source PNGs and refuses overwrites.

Remote status: applied and verified on 2026-12-02 in a single transaction.
Verification confirmed ten available areas, 15 promotions with image paths,
zero remaining selected vault records, 31 shared species with their original
portraits and fields preserved, and 110 memberships. Full record comparisons
passed with `node output/ca/verify-remote.mjs`. All 55 new WebP files and
31 canonical shared paths validated; `npm.cmd run build` passed. Image
generation used the built-in tool; prompts are in `output/ca/prompts.json`
and source/destination provenance in `output/ca/images.json`.

Distribution references:

- [Great Bear Lake cisco diversity, DFO](https://nwtdiscoveryportal.enr.gov.nt.ca/geoportaldocuments/Howland%20et%20al.%202013%20CSAS%20Res%20Doc%202013-106%20GBL%20Cisco%20Diversity.pdf)
- [Great Slave Lake fish surveys, DFO](https://nwtdiscoveryportal.enr.gov.nt.ca/geoportaldocuments/DFO%20Technical%20Report_GSL-CIMP.pdf)
- [Goldeye distribution, Northwest Territories](https://www.gov.nt.ca/species-search/hiodon-alosoides)
- [Lake of the Woods fisheries, Minnesota DNR](https://www.dnr.state.mn.us/lakeofthewoods/index.html)
- [Lake Nipigon fisheries plan, Ontario](https://ero.ontario.ca/notice/019-2366)
- [Lake Simcoe monitoring report](https://lsrca.on.ca/wp-content/uploads/2023/07/moecc-lake-simcoe-monitoring-opt.pdf)
- [Campbell River fish inventory, British Columbia](https://a100.gov.bc.ca/pub/acat/public/viewReport.do?reportId=14767)
- [Skeena River salmonid study, UC Davis](https://cwseducation.ucdavis.edu/class/26/ecology-and-geomorphology-streams-skeena-river-study-salmonid-aquatic-invertebrate-habitat)
- [Fraser sturgeon and river salmon fisheries, DFO](https://www.pac.dfo-mpo.gc.ca/analyses-econom-analysis/fisheries-peches/rec/fresh-douce-2024-eng.html)
- [Miramichi striped bass and salmon, DFO](https://www.glf.dfo-mpo.gc.ca/en/frequently-asked-questions-faq-about-striped-bass)
- [Miramichi estuary fish sampling](https://www.facetsjournal.com/doi/10.1139/facets-2025-0012)
- [St. Lawrence fish distribution, NOAA](https://www.fisheries.noaa.gov/inport/item/64956/full-list)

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

## Vietnam forest species (2026-12-01)

The three existing VN scenes with no species memberships have been populated:
HaGiang (9 species), HaTinh (10), and CaMau (9). The allocation contains 28
memberships and 23 distinct species, including ten promoted vault records.
The freshwater CaMau forest scene uses a U Minh Ha assemblage. Northern
river species remain in HaGiang, while HaTinh uses a central Vietnamese
river/forest assemblage. Weights are relative gameplay encounter choices,
not measured population abundance.

Promotions preserve original UUIDs, timestamps, names, classifications, and
all gameplay statistics. Only location (`VN`) and image are set. Existing
shared species keep their canonical portraits and gain the VN location tag
where necessary. The ten new 1536 x 1024 portraits are in
`public/fish/VN/<Scientific-name>.webp`; `species.image` uses the matching
`/fish/VN/...` public path. Each is a generated natural-history illustration
with real alpha transparency, a left-facing whole fish, and no labels.
Composition follows the inspected `Carp.webp` sample.

Remote status: applied and verified on `qxgiisntmkiehpptjsud` in one
transaction using `scripts/supabase/seed-vn-forest-species.sql`. The selected
vault records are gone, all ten promoted records and image paths are present,
and the 28 memberships match the saved plan. Existing area settings are
preserved, including `is_available = false` on all three areas. This content
update does not open the areas to players.

Backups, allocation, exact built-in image_gen prompts, image provenance,
alpha validation, remote verification, and a fish contact sheet are under
`output/vn/`. `database-backup.json` includes complete original shared
species and area rows; `promotion-source-backup.json` contains the original
vault rows. `validate-sql.mjs` runs the actual seed twice in PGlite and checks
idempotency, membership weights, source fields, and area preservation.
`verify-assets.mjs` checks all 23 canonical portrait paths and all ten new
images' dimensions and alpha. The asset importer refuses overwrites.

Distribution references:

- [Ha Giang river fauna](https://baotuyenquang.com.vn/kinh-te/201708/mot-so-loai-ca-quy-hiem-o-thuong-nguon-song-lo-song-gam-can-duoc-bao-ve-709341/)
- [Ngan Pho fish survey, Vinh University (2024)](https://canbo.vinhuni.edu.vn/Resources/Upload/User/ScientificResearchProof/1926/NCKH_1926_20241106203946.pdf)
- [Rao Cai fish checklist (Ha Tinh)](https://thuvienso.net/document/view/da-dang-thanh-phan-loai-ca-o-song-rao-cai-tinh-ha-tinh-325662)
- [U Minh Ha inland fish assemblage study](https://researchoutput.csu.edu.au/ws/portalfiles/portal/301506826/Do_Inland_Protected_Areas_Work_Catch_and_Culture_2010.pdf)
- [Ca Mau conservation plan, U Minh Ha roster (2025)](https://cdn.thuviennhadat.vn/upload/hinh-anh-bai-viet/NTTH/thang-12/30-12-2025/de-an.pdf)

Validation completed: local seed test (two runs), remote record comparison,
23 asset paths, ten alpha-preserving WebP conversions, and `npm.cmd run build`.
