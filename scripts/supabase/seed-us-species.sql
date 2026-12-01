-- US catalog data promotion; project_ref: qxgiisntmkiehpptjsud.
-- User requested moving matching vault records and diverse area assignments.
-- Backup: output/us-species-backup-20261201.json
-- Only existing US areas are targeted. Alaska/02 and Alaska/03 have no area record.
-- Preserve all source columns/IDs except location (US) and verified marine fish_type.
-- Existing area memberships, weights, depths and boundaries are preserved on reruns.
-- Weights are relative gameplay choices, not measured ecological abundance.
-- Sources:
-- https://www.adfg.alaska.gov/download/Technical%20Papers/TP362.pdf
-- https://www.adfg.alaska.gov/index.cfm?adfg=ByAreaSouthcentralUpperKenai.fishingInfo
-- https://fwp.mt.gov/binaries/content/assets/fwp/fish/statewide-fisheries-management-plan/part-ii.pdf
-- https://myodfw.com/fishing/columbia-zone
-- https://ohiodnr.gov/buy-and-apply/hunting-fishing-boating/fishing-resources/fishing-lake-erie
-- https://vtfishandwildlife.com/fish/fishing-opportunities/family-friendly-fishing/button-bay-state-park-on-lake-champlain
-- https://tpwd.texas.gov/fishboat/fish/recreational/lakes/fork/index.phtml
-- https://myfwc.com/fishing/freshwater/sites-forecasts/s/lake-okeechobee/
-- https://www.nps.gov/glca/learn/nature/fish.htm
-- https://www.chesapeakebay.net/discover/field-guide
-- https://myfwc.com/fishing/saltwater/outreach/wheretofish/
BEGIN;
SET LOCAL lock_timeout = '10s';
SET LOCAL statement_timeout = '60s';
LOCK TABLE public.fishing_areas, public.species_in_vault, public.species, public.species_in_area IN SHARE ROW EXCLUSIVE MODE;
DO $us_seed$
DECLARE
  plan jsonb := $plan${
  "Alaska/01": {
    "Arctic grayling": 100,
    "Northern pike": 70,
    "Burbot": 45,
    "Broad whitefish": 70,
    "Humpback whitefish": 60,
    "Round whitefish": 40,
    "Longnose sucker": 60,
    "Slimy sculpin": 50,
    "Alaska blackfish": 45,
    "Stenodus nelma": 20,
    "Chum salmon": 30,
    "Chinook salmon": 10,
    "Coho salmon": 20
  },
  "Kenai River": {
    "Sockeye salmon": 100,
    "Coho salmon": 80,
    "Chinook salmon": 40,
    "Pink salmon": 65,
    "Rainbow trout": 85,
    "Dolly varden": 80,
    "Chum salmon": 15,
    "Slimy sculpin": 35
  },
  "Yellowstone River": {
    "Cutthroat trout": 90,
    "Rainbow trout": 80,
    "Sea trout": 75,
    "Mountain whitefish": 100,
    "Longnose sucker": 40
  },
  "Columbia River": {
    "Chinook salmon": 85,
    "Coho salmon": 65,
    "Sockeye salmon": 45,
    "Rainbow trout": 75,
    "White sturgeon": 25,
    "American shad": 100,
    "Smallmouth bass": 85,
    "Walleye": 65,
    "Channel catfish": 50,
    "American yellow perch": 60,
    "Common carp": 65,
    "Mountain whitefish": 40
  },
  "Lake Erie": {
    "Walleye": 100,
    "American yellow perch": 100,
    "Smallmouth bass": 80,
    "White bass": 75,
    "Freshwater drum": 70,
    "Channel catfish": 55,
    "Common carp": 60,
    "Rainbow trout": 45,
    "Burbot": 25,
    "Lake trout": 20,
    "Lake whitefish": 25,
    "Largemouth black bass": 40,
    "Black crappie": 45,
    "Bluegill": 50,
    "Pumpkinseed": 45,
    "Northern pike": 20
  },
  "Lake Champlain": {
    "Smallmouth bass": 90,
    "Largemouth black bass": 85,
    "Northern pike": 70,
    "Walleye": 55,
    "Lake trout": 65,
    "Atlantic salmon": 40,
    "Rainbow trout": 40,
    "Sea trout": 30,
    "American yellow perch": 100,
    "Bluegill": 80,
    "Pumpkinseed": 75,
    "Black crappie": 65,
    "Bowfin": 45,
    "Longnose gar": 35,
    "Freshwater drum": 45,
    "Common carp": 60,
    "Brown bullhead": 60,
    "White perch": 65,
    "Chain pickerel": 40
  },
  "Lake Fork": {
    "Largemouth black bass": 100,
    "White crappie": 85,
    "Black crappie": 75,
    "Channel catfish": 75,
    "Blue catfish": 45,
    "Flathead catfish": 25,
    "White bass": 65,
    "Bluegill": 85,
    "Redear sunfish": 65,
    "Warmouth": 45,
    "Longnose gar": 30,
    "Common carp": 40
  },
  "Lake Okeechobee": {
    "Largemouth black bass": 100,
    "Bluegill": 100,
    "Redear sunfish": 85,
    "Black crappie": 90,
    "Channel catfish": 60,
    "White catfish": 45,
    "Brown bullhead": 45,
    "Yellow bullhead": 55,
    "Florida gar": 55,
    "Bowfin": 45,
    "Warmouth": 65,
    "Chain pickerel": 35
  },
  "Lake Powell": {
    "Striped bass": 100,
    "Smallmouth bass": 95,
    "Largemouth black bass": 65,
    "Walleye": 55,
    "Channel catfish": 75,
    "Black crappie": 65,
    "Bluegill": 85,
    "Green sunfish": 70,
    "Common carp": 50
  },
  "Chesapeake Bay": {
    "Striped bass": 100,
    "White perch": 100,
    "Atlantic croaker": 85,
    "Spot croaker": 90,
    "Bluefish": 65,
    "Summer flounder": 65,
    "Red drum": 40,
    "Black drum": 30,
    "Cobia": 25,
    "Spotted weakfish": 45,
    "Atlantic Spanish mackerel": 45,
    "Atlantic menhaden": 80,
    "American shad": 30,
    "Hickory shad": 35,
    "Blue catfish": 50,
    "Channel catfish": 40,
    "Flathead grey mullet": 45
  },
  "Florida Keys": {
    "Tarpon": 60,
    "Bonefish": 55,
    "Permit": 40,
    "Common snook": 70,
    "Grey snapper": 100,
    "Mutton snapper": 65,
    "Red grouper": 55,
    "Black grouper": 45,
    "Gag": 35,
    "Hogfish": 50,
    "King mackerel": 55,
    "Atlantic Spanish mackerel": 65,
    "Cobia": 35,
    "Spotted weakfish": 70,
    "Red drum": 45,
    "Flathead grey mullet": 90
  }
}$plan$::jsonb;
  marine_names jsonb := '["Atlantic croaker","Spot croaker","Bluefish","Summer flounder","Red drum","Black drum","Cobia","Spotted weakfish","Atlantic Spanish mackerel","Atlantic menhaden","Flathead grey mullet","Tarpon","Bonefish","Permit","Common snook","Grey snapper","Mutton snapper","Red grouper","Black grouper","Gag","Hogfish","King mackerel"]'::jsonb;
  expected_species integer := 74;
  expected_links integer := 139;
  actual integer;
BEGIN
  SELECT count(*) INTO actual FROM jsonb_object_keys(plan) path
  JOIN public.fishing_areas a ON a.scene_path = '/area/US/' || path
  JOIN public.countries c ON c.id = a.country_id AND c.code = 'US';
  IF actual <> 11 THEN RAISE EXCEPTION 'Expected exactly 11 matching US areas, found %', actual; END IF;

  -- Reject missing species, duplicate names and conflicting IDs before any write.
  IF EXISTS (
    SELECT requested.name
    FROM (SELECT DISTINCT fish.key AS name FROM jsonb_each(plan) area CROSS JOIN LATERAL jsonb_each(area.value) fish) requested
    LEFT JOIN (
      SELECT id, name FROM public.species_in_vault
      UNION
      SELECT id, name FROM public.species
    ) catalog ON catalog.name = requested.name
    GROUP BY requested.name HAVING count(catalog.id) <> 1
  ) THEN RAISE EXCEPTION 'Missing or ambiguous species name'; END IF;
  IF EXISTS (
    SELECT 1 FROM public.species_in_vault v JOIN public.species s USING (id)
    WHERE EXISTS (SELECT 1 FROM jsonb_each(plan) area WHERE area.value ? v.name)
      AND to_jsonb(s) IS DISTINCT FROM (
        to_jsonb(v) || jsonb_build_object('location', 'US', 'fish_type',
          CASE WHEN marine_names ? v.name THEN 'salt_water' ELSE v.fish_type END)
      )
  ) THEN RAISE EXCEPTION 'Conflicting species ID; refusing to overwrite'; END IF;

  INSERT INTO public.species
  SELECT (jsonb_populate_record(NULL::public.species,
    to_jsonb(v) || jsonb_build_object('location', 'US', 'fish_type',
      CASE WHEN marine_names ? v.name THEN 'salt_water' ELSE v.fish_type END))).*
  FROM public.species_in_vault v
  WHERE EXISTS (SELECT 1 FROM jsonb_each(plan) area WHERE area.value ? v.name)
  ON CONFLICT (id) DO NOTHING;

  INSERT INTO public.species_in_area (area_id, species_id, weight_rate, depth_scope_id, boundary)
  SELECT a.id, s.id, (fish.value #>> '{}')::integer, NULL, (
    SELECT existing.boundary FROM public.species_in_area existing
    WHERE existing.area_id = a.id ORDER BY existing.species_id LIMIT 1
  )
  FROM jsonb_each(plan) area
  JOIN public.fishing_areas a ON a.scene_path = '/area/US/' || area.key
  JOIN public.countries c ON c.id = a.country_id AND c.code = 'US'
  CROSS JOIN LATERAL jsonb_each(area.value) fish
  JOIN public.species s ON s.name = fish.key
  ON CONFLICT (area_id, species_id) DO NOTHING;

  SELECT count(DISTINCT s.id) INTO actual FROM public.species s
  WHERE EXISTS (SELECT 1 FROM jsonb_each(plan) area WHERE area.value ? s.name);
  IF actual <> expected_species THEN RAISE EXCEPTION 'Expected % species, found %', expected_species, actual; END IF;
  SELECT count(*) INTO actual
  FROM jsonb_each(plan) area
  JOIN public.fishing_areas a ON a.scene_path = '/area/US/' || area.key
  CROSS JOIN LATERAL jsonb_each(area.value) fish
  JOIN public.species s ON s.name = fish.key
  JOIN public.species_in_area sa ON sa.area_id = a.id AND sa.species_id = s.id
  WHERE sa.weight_rate > 0;
  IF actual <> expected_links THEN RAISE EXCEPTION 'Expected % positive memberships, found %', expected_links, actual; END IF;

  -- Remove only records verified as fully copied (including gameplay fields).
  DELETE FROM public.species_in_vault v USING public.species s
  WHERE s.id = v.id
    AND EXISTS (SELECT 1 FROM jsonb_each(plan) area WHERE area.value ? v.name)
    AND to_jsonb(s) = (
      to_jsonb(v) || jsonb_build_object('location', 'US', 'fish_type',
        CASE WHEN marine_names ? v.name THEN 'salt_water' ELSE v.fish_type END)
    );
  IF EXISTS (
    SELECT 1 FROM public.species_in_vault v
    WHERE EXISTS (SELECT 1 FROM jsonb_each(plan) area WHERE area.value ? v.name)
  ) THEN RAISE EXCEPTION 'Some selected vault records were not safely moved'; END IF;
END;
$us_seed$;
COMMIT;
