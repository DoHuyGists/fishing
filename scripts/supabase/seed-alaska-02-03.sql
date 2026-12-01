-- Alaska 02/03 data seed; project_ref: qxgiisntmkiehpptjsud.
-- Authorized by the user's request to create both areas and species memberships.
-- Images are generic Alaska scenes: lake (02), river (03).
-- Map positions are approximate game markers near Alaska 01, not surveyed sites.
-- Keep the ICE zone and survival mode used by Alaska 01.
-- Species are a regional gameplay mix; weights are relative, not field abundance.
-- Sources:
-- https://www.adfg.alaska.gov/index.cfm?adfg=SportByAreaInterior.main
-- https://dec.alaska.gov/media/8187/int-scp-d-sensitive-areas.pdf
-- Existing records and memberships are preserved on reruns.
BEGIN;
SET LOCAL lock_timeout = '10s';
SET LOCAL statement_timeout = '60s';
LOCK TABLE public.fishing_areas, public.species_in_area IN SHARE ROW EXCLUSIVE MODE;
DO $alaska$
DECLARE
  us_id constant uuid := 'cd988647-2faa-4dea-accb-4c292c8a3f06';
  ice_id uuid;
  area_plan jsonb := '[
    {"title":"Alaska 02","scene_path":"/area/US/Alaska/02",
     "location":{"k":10.798931425052594,"lat":65.53920116664372,"lon":-150.09593286419303},
     "fishing_boundary":[{"x":5,"y":47},{"x":28,"y":44},{"x":36,"y":39},{"x":60,"y":39},{"x":78,"y":44},{"x":95,"y":45},{"x":95,"y":73},{"x":83,"y":80},{"x":65,"y":85},{"x":29,"y":85},{"x":15,"y":76},{"x":5,"y":72}]},
    {"title":"Alaska 03","scene_path":"/area/US/Alaska/03",
     "location":{"k":10.798931425052594,"lat":65.46920116664372,"lon":-149.85593286419303},
     "fishing_boundary":[{"x":6,"y":49},{"x":34,"y":49},{"x":62,"y":44},{"x":79,"y":40},{"x":91,"y":41},{"x":95,"y":47},{"x":95,"y":73},{"x":86,"y":80},{"x":22,"y":85},{"x":12,"y":81},{"x":6,"y":70}]}
  ]';
  species_plan jsonb := '{
    "Alaska 02":{"Arctic grayling":85,"Northern pike":100,"Burbot":65,"Lake trout":70,"Broad whitefish":60,"Humpback whitefish":75,"Round whitefish":55,"Longnose sucker":65,"Slimy sculpin":45,"Alaska blackfish":35},
    "Alaska 03":{"Arctic grayling":100,"Northern pike":45,"Burbot":55,"Broad whitefish":80,"Humpback whitefish":70,"Round whitefish":50,"Longnose sucker":60,"Slimy sculpin":40,"Stenodus nelma":35,"Chum salmon":65,"Chinook salmon":20,"Coho salmon":60}
  }';
  area_count integer;
  link_count integer;
BEGIN
  SELECT id INTO STRICT ice_id FROM public.zones WHERE code = 'ICE';
  IF NOT EXISTS (SELECT 1 FROM public.fishing_areas
    WHERE scene_path = '/area/US/Alaska/01' AND country_id = us_id)
  THEN RAISE EXCEPTION 'Expected US Alaska 01 reference area is missing'; END IF;

  IF EXISTS (
    SELECT 1 FROM jsonb_array_elements(area_plan) a
    JOIN public.fishing_areas f ON f.scene_path = a->>'scene_path'
    GROUP BY a->>'scene_path'
    HAVING count(*) <> 1 OR bool_or(f.country_id IS DISTINCT FROM us_id)
  ) THEN RAISE EXCEPTION 'Duplicate or foreign-country Alaska scene'; END IF;

  IF EXISTS (
    SELECT fish.key FROM jsonb_each(species_plan) a
    CROSS JOIN LATERAL jsonb_each(a.value) fish
    LEFT JOIN public.species s ON s.name = fish.key
    GROUP BY a.key, fish.key HAVING count(s.id) <> 1
  ) THEN RAISE EXCEPTION 'Missing or ambiguous species'; END IF;

  INSERT INTO public.fishing_areas
    (country_id, title, scene_path, location, fishing_boundary, zone_id,
     timezone, is_available, survival_mode, allow_depth_tool, max_depth)
  SELECT us_id, a->>'title', a->>'scene_path', a->'location',
    a->'fishing_boundary', ice_id, 'America/Anchorage', true, true, false, null
  FROM jsonb_array_elements(area_plan) a
  WHERE NOT EXISTS (SELECT 1 FROM public.fishing_areas f
    WHERE f.scene_path = a->>'scene_path');

  INSERT INTO public.species_in_area
    (area_id, species_id, weight_rate, depth_scope_id, boundary)
  SELECT f.id, s.id, (fish.value #>> '{}')::integer, null,
    (SELECT existing.boundary FROM public.species_in_area existing
     WHERE existing.area_id = f.id ORDER BY existing.species_id LIMIT 1)
  FROM jsonb_each(species_plan) a
  CROSS JOIN LATERAL jsonb_each(a.value) fish
  JOIN public.species s ON s.name = fish.key
  JOIN public.fishing_areas f ON f.country_id = us_id
    AND f.scene_path = '/area/US/Alaska/' || right(a.key, 2)
  ON CONFLICT (area_id, species_id) DO NOTHING;

  SELECT count(*) INTO area_count FROM public.fishing_areas
  WHERE country_id = us_id AND scene_path IN ('/area/US/Alaska/02','/area/US/Alaska/03');
  SELECT count(*) INTO link_count
  FROM jsonb_each(species_plan) a
  CROSS JOIN LATERAL jsonb_each(a.value) fish
  JOIN public.species s ON s.name = fish.key
  JOIN public.fishing_areas f ON f.country_id = us_id
    AND f.scene_path = '/area/US/Alaska/' || right(a.key, 2)
  JOIN public.species_in_area link ON link.area_id = f.id AND link.species_id = s.id
  WHERE link.weight_rate > 0;
  IF area_count <> 2 OR link_count <> 22
  THEN RAISE EXCEPTION 'Incomplete Alaska seed: % areas, % memberships', area_count, link_count; END IF;
END
$alaska$;
COMMIT;

