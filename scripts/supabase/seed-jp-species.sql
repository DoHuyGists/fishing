-- JP catalog promotion; project_ref qxgiisntmkiehpptjsud.
-- Backup: output/jp-species-backup-20261201.json
-- Match five existing inland scenes; preserve source fields except location=JP.
-- Relative weights are gameplay choices, not ecological abundance estimates.
-- Cold river reaches are included for Sendai/Toyama; Matsue includes lake tributaries.
-- Sources:
-- https://www.city.sendai.jp/waka-katsudo/wakabayashiku/machizukuri/miryoku/mizube/ikimono.html
-- https://www.hkd.mlit.go.jp/ks/tisui/obpsos00000008kp.html
-- https://www.pref.shimane.lg.jp/infra/river/kasen/hoshin/index.data/hokuseiiki.pdf
-- https://www.pref.toyama.jp/documents/5164/01452226.pdf
-- https://www.pref.kagoshima.jp/ad05/kurashi-kankyo/kankyo/suishitu/keikaku/documents/2342_20210331123004-1.pdf
BEGIN;
SET LOCAL lock_timeout='10s';
LOCK TABLE public.species_in_vault, public.species, public.species_in_area IN SHARE ROW EXCLUSIVE MODE;
DO $jp$
BEGIN
IF (SELECT count(*) FROM public.fishing_areas WHERE id IN ('80363379-a1ec-4434-ad49-eb3906a84b9e'::uuid,'45d7acb1-ed01-446f-b7df-c464d5f58a96'::uuid,'dcf0fd7c-eaf0-44e9-9447-526b79357ece'::uuid,'e563cb8a-ac54-41b6-86d2-8c675a0f8006'::uuid,'b5e780db-462c-45ac-8836-2c7d3e50347d'::uuid) AND scene_path LIKE '/area/JP/%') <> 5 THEN RAISE EXCEPTION 'JP areas changed'; END IF;
IF EXISTS(SELECT 1 FROM public.species WHERE id IN ('63e7420e-d026-4bc1-b347-e99445a3c654'::uuid,'2ad80845-172a-4852-b133-46732feb0c95'::uuid,'042a4fe8-f829-4261-9906-fe3560ce7b1f'::uuid,'471e2040-aa3a-4cb2-91ca-b0515c6a3a63'::uuid,'2c8622e7-7dc2-4812-9012-599587111322'::uuid,'63962964-b426-4f0e-808e-8e861daec3f0'::uuid,'50a93e4f-c5de-4fc3-b4bd-504d268b71ad'::uuid,'d12d54d5-75c1-42e1-9985-4a75ea07f6a8'::uuid,'0d06c144-7d8a-418d-b2d8-4eb19045bc2c'::uuid,'bd61dd7d-f24f-47e1-952a-cafebaf38118'::uuid,'564e44f4-1150-457f-8c5a-59b9cfb07569'::uuid,'67fb8ab0-cbef-477a-bbe2-dca655cf1712'::uuid,'fd340e5a-df3f-4948-949a-01ac07c95d16'::uuid,'590f06e5-e62c-4db9-bd44-b092b3754968'::uuid,'efba5e02-96bf-4602-babe-ebe89dc7259d'::uuid,'cf86c1fa-7aab-4541-85ab-9e68f51876d8'::uuid,'dfd5f9f5-5f4b-4cd2-93bd-0e8c2db1608c'::uuid,'cd8cf9e0-2f73-4b3d-b329-114c0993d524'::uuid,'aa6c6576-bade-4777-916e-f0c1564837b1'::uuid,'9f1ca450-cd59-44d8-bbca-d728fcd41ddd'::uuid,'91ced4a0-99a5-4fd5-9772-1f48bc4a6d4f'::uuid,'d8820224-db4d-4aff-9dbf-649c9a63e6ad'::uuid,'35dc0ef5-6140-40d4-b2d4-a5a551852e80'::uuid,'481044fc-ac65-4af4-86e6-a5bbb76f0f3b'::uuid,'539938f1-1045-4503-8ad7-b89409e5fab5'::uuid,'75048781-12a9-4412-a788-f262ee89ce67'::uuid) AND location IS DISTINCT FROM 'JP') THEN RAISE EXCEPTION 'Unexpected species ID collision'; END IF;
INSERT INTO public.species
SELECT (jsonb_populate_record(NULL::public.species,to_jsonb(v)||'{"location":"JP"}'::jsonb)).*
FROM public.species_in_vault v WHERE v.id IN ('63e7420e-d026-4bc1-b347-e99445a3c654'::uuid,'2ad80845-172a-4852-b133-46732feb0c95'::uuid,'042a4fe8-f829-4261-9906-fe3560ce7b1f'::uuid,'471e2040-aa3a-4cb2-91ca-b0515c6a3a63'::uuid,'2c8622e7-7dc2-4812-9012-599587111322'::uuid,'63962964-b426-4f0e-808e-8e861daec3f0'::uuid,'50a93e4f-c5de-4fc3-b4bd-504d268b71ad'::uuid,'d12d54d5-75c1-42e1-9985-4a75ea07f6a8'::uuid,'0d06c144-7d8a-418d-b2d8-4eb19045bc2c'::uuid,'bd61dd7d-f24f-47e1-952a-cafebaf38118'::uuid,'564e44f4-1150-457f-8c5a-59b9cfb07569'::uuid,'67fb8ab0-cbef-477a-bbe2-dca655cf1712'::uuid,'fd340e5a-df3f-4948-949a-01ac07c95d16'::uuid,'590f06e5-e62c-4db9-bd44-b092b3754968'::uuid,'efba5e02-96bf-4602-babe-ebe89dc7259d'::uuid,'cf86c1fa-7aab-4541-85ab-9e68f51876d8'::uuid,'dfd5f9f5-5f4b-4cd2-93bd-0e8c2db1608c'::uuid,'cd8cf9e0-2f73-4b3d-b329-114c0993d524'::uuid,'aa6c6576-bade-4777-916e-f0c1564837b1'::uuid,'9f1ca450-cd59-44d8-bbca-d728fcd41ddd'::uuid,'91ced4a0-99a5-4fd5-9772-1f48bc4a6d4f'::uuid,'d8820224-db4d-4aff-9dbf-649c9a63e6ad'::uuid,'35dc0ef5-6140-40d4-b2d4-a5a551852e80'::uuid,'481044fc-ac65-4af4-86e6-a5bbb76f0f3b'::uuid,'539938f1-1045-4503-8ad7-b89409e5fab5'::uuid,'75048781-12a9-4412-a788-f262ee89ce67'::uuid)
ON CONFLICT (id) DO NOTHING;
IF (SELECT count(*) FROM public.species WHERE id IN ('63e7420e-d026-4bc1-b347-e99445a3c654'::uuid,'2ad80845-172a-4852-b133-46732feb0c95'::uuid,'042a4fe8-f829-4261-9906-fe3560ce7b1f'::uuid,'471e2040-aa3a-4cb2-91ca-b0515c6a3a63'::uuid,'2c8622e7-7dc2-4812-9012-599587111322'::uuid,'63962964-b426-4f0e-808e-8e861daec3f0'::uuid,'50a93e4f-c5de-4fc3-b4bd-504d268b71ad'::uuid,'d12d54d5-75c1-42e1-9985-4a75ea07f6a8'::uuid,'0d06c144-7d8a-418d-b2d8-4eb19045bc2c'::uuid,'bd61dd7d-f24f-47e1-952a-cafebaf38118'::uuid,'564e44f4-1150-457f-8c5a-59b9cfb07569'::uuid,'67fb8ab0-cbef-477a-bbe2-dca655cf1712'::uuid,'fd340e5a-df3f-4948-949a-01ac07c95d16'::uuid,'590f06e5-e62c-4db9-bd44-b092b3754968'::uuid,'efba5e02-96bf-4602-babe-ebe89dc7259d'::uuid,'cf86c1fa-7aab-4541-85ab-9e68f51876d8'::uuid,'dfd5f9f5-5f4b-4cd2-93bd-0e8c2db1608c'::uuid,'cd8cf9e0-2f73-4b3d-b329-114c0993d524'::uuid,'aa6c6576-bade-4777-916e-f0c1564837b1'::uuid,'9f1ca450-cd59-44d8-bbca-d728fcd41ddd'::uuid,'91ced4a0-99a5-4fd5-9772-1f48bc4a6d4f'::uuid,'d8820224-db4d-4aff-9dbf-649c9a63e6ad'::uuid,'35dc0ef5-6140-40d4-b2d4-a5a551852e80'::uuid,'481044fc-ac65-4af4-86e6-a5bbb76f0f3b'::uuid,'539938f1-1045-4503-8ad7-b89409e5fab5'::uuid,'75048781-12a9-4412-a788-f262ee89ce67'::uuid) AND location='JP')<>26 THEN RAISE EXCEPTION 'Missing promoted species'; END IF;
IF EXISTS(SELECT 1 FROM public.species_in_vault v JOIN public.species s USING(id) WHERE v.id IN ('63e7420e-d026-4bc1-b347-e99445a3c654'::uuid,'2ad80845-172a-4852-b133-46732feb0c95'::uuid,'042a4fe8-f829-4261-9906-fe3560ce7b1f'::uuid,'471e2040-aa3a-4cb2-91ca-b0515c6a3a63'::uuid,'2c8622e7-7dc2-4812-9012-599587111322'::uuid,'63962964-b426-4f0e-808e-8e861daec3f0'::uuid,'50a93e4f-c5de-4fc3-b4bd-504d268b71ad'::uuid,'d12d54d5-75c1-42e1-9985-4a75ea07f6a8'::uuid,'0d06c144-7d8a-418d-b2d8-4eb19045bc2c'::uuid,'bd61dd7d-f24f-47e1-952a-cafebaf38118'::uuid,'564e44f4-1150-457f-8c5a-59b9cfb07569'::uuid,'67fb8ab0-cbef-477a-bbe2-dca655cf1712'::uuid,'fd340e5a-df3f-4948-949a-01ac07c95d16'::uuid,'590f06e5-e62c-4db9-bd44-b092b3754968'::uuid,'efba5e02-96bf-4602-babe-ebe89dc7259d'::uuid,'cf86c1fa-7aab-4541-85ab-9e68f51876d8'::uuid,'dfd5f9f5-5f4b-4cd2-93bd-0e8c2db1608c'::uuid,'cd8cf9e0-2f73-4b3d-b329-114c0993d524'::uuid,'aa6c6576-bade-4777-916e-f0c1564837b1'::uuid,'9f1ca450-cd59-44d8-bbca-d728fcd41ddd'::uuid,'91ced4a0-99a5-4fd5-9772-1f48bc4a6d4f'::uuid,'d8820224-db4d-4aff-9dbf-649c9a63e6ad'::uuid,'35dc0ef5-6140-40d4-b2d4-a5a551852e80'::uuid,'481044fc-ac65-4af4-86e6-a5bbb76f0f3b'::uuid,'539938f1-1045-4503-8ad7-b89409e5fab5'::uuid,'75048781-12a9-4412-a788-f262ee89ce67'::uuid) AND (to_jsonb(s)-'location'-'image') IS DISTINCT FROM (to_jsonb(v)-'location'-'image')) THEN RAISE EXCEPTION 'Promoted record differs'; END IF;
DELETE FROM public.species_in_vault WHERE id IN ('63e7420e-d026-4bc1-b347-e99445a3c654'::uuid,'2ad80845-172a-4852-b133-46732feb0c95'::uuid,'042a4fe8-f829-4261-9906-fe3560ce7b1f'::uuid,'471e2040-aa3a-4cb2-91ca-b0515c6a3a63'::uuid,'2c8622e7-7dc2-4812-9012-599587111322'::uuid,'63962964-b426-4f0e-808e-8e861daec3f0'::uuid,'50a93e4f-c5de-4fc3-b4bd-504d268b71ad'::uuid,'d12d54d5-75c1-42e1-9985-4a75ea07f6a8'::uuid,'0d06c144-7d8a-418d-b2d8-4eb19045bc2c'::uuid,'bd61dd7d-f24f-47e1-952a-cafebaf38118'::uuid,'564e44f4-1150-457f-8c5a-59b9cfb07569'::uuid,'67fb8ab0-cbef-477a-bbe2-dca655cf1712'::uuid,'fd340e5a-df3f-4948-949a-01ac07c95d16'::uuid,'590f06e5-e62c-4db9-bd44-b092b3754968'::uuid,'efba5e02-96bf-4602-babe-ebe89dc7259d'::uuid,'cf86c1fa-7aab-4541-85ab-9e68f51876d8'::uuid,'dfd5f9f5-5f4b-4cd2-93bd-0e8c2db1608c'::uuid,'cd8cf9e0-2f73-4b3d-b329-114c0993d524'::uuid,'aa6c6576-bade-4777-916e-f0c1564837b1'::uuid,'9f1ca450-cd59-44d8-bbca-d728fcd41ddd'::uuid,'91ced4a0-99a5-4fd5-9772-1f48bc4a6d4f'::uuid,'d8820224-db4d-4aff-9dbf-649c9a63e6ad'::uuid,'35dc0ef5-6140-40d4-b2d4-a5a551852e80'::uuid,'481044fc-ac65-4af4-86e6-a5bbb76f0f3b'::uuid,'539938f1-1045-4503-8ad7-b89409e5fab5'::uuid,'75048781-12a9-4412-a788-f262ee89ce67'::uuid);
INSERT INTO public.species_in_area(area_id,species_id,weight_rate)
VALUES ('80363379-a1ec-4434-ad49-eb3906a84b9e'::uuid,'bd61dd7d-f24f-47e1-952a-cafebaf38118'::uuid,75),
('80363379-a1ec-4434-ad49-eb3906a84b9e'::uuid,'75048781-12a9-4412-a788-f262ee89ce67'::uuid,30),
('80363379-a1ec-4434-ad49-eb3906a84b9e'::uuid,'2c8622e7-7dc2-4812-9012-599587111322'::uuid,100),
('80363379-a1ec-4434-ad49-eb3906a84b9e'::uuid,'590f06e5-e62c-4db9-bd44-b092b3754968'::uuid,80),
('80363379-a1ec-4434-ad49-eb3906a84b9e'::uuid,'fd340e5a-df3f-4948-949a-01ac07c95d16'::uuid,70),
('80363379-a1ec-4434-ad49-eb3906a84b9e'::uuid,'539938f1-1045-4503-8ad7-b89409e5fab5'::uuid,55),
('80363379-a1ec-4434-ad49-eb3906a84b9e'::uuid,'042a4fe8-f829-4261-9906-fe3560ce7b1f'::uuid,45),
('80363379-a1ec-4434-ad49-eb3906a84b9e'::uuid,'2ad80845-172a-4852-b133-46732feb0c95'::uuid,60),
('80363379-a1ec-4434-ad49-eb3906a84b9e'::uuid,'0d06c144-7d8a-418d-b2d8-4eb19045bc2c'::uuid,60),
('80363379-a1ec-4434-ad49-eb3906a84b9e'::uuid,'9f1ca450-cd59-44d8-bbca-d728fcd41ddd'::uuid,70),
('80363379-a1ec-4434-ad49-eb3906a84b9e'::uuid,'cf86c1fa-7aab-4541-85ab-9e68f51876d8'::uuid,50),
('80363379-a1ec-4434-ad49-eb3906a84b9e'::uuid,'50a93e4f-c5de-4fc3-b4bd-504d268b71ad'::uuid,65),
('45d7acb1-ed01-446f-b7df-c464d5f58a96'::uuid,'67fb8ab0-cbef-477a-bbe2-dca655cf1712'::uuid,15),
('45d7acb1-ed01-446f-b7df-c464d5f58a96'::uuid,'d8820224-db4d-4aff-9dbf-649c9a63e6ad'::uuid,85),
('45d7acb1-ed01-446f-b7df-c464d5f58a96'::uuid,'efba5e02-96bf-4602-babe-ebe89dc7259d'::uuid,65),
('45d7acb1-ed01-446f-b7df-c464d5f58a96'::uuid,'471e2040-aa3a-4cb2-91ca-b0515c6a3a63'::uuid,100),
('45d7acb1-ed01-446f-b7df-c464d5f58a96'::uuid,'dfd5f9f5-5f4b-4cd2-93bd-0e8c2db1608c'::uuid,60),
('45d7acb1-ed01-446f-b7df-c464d5f58a96'::uuid,'cd8cf9e0-2f73-4b3d-b329-114c0993d524'::uuid,55),
('45d7acb1-ed01-446f-b7df-c464d5f58a96'::uuid,'539938f1-1045-4503-8ad7-b89409e5fab5'::uuid,85),
('45d7acb1-ed01-446f-b7df-c464d5f58a96'::uuid,'0d06c144-7d8a-418d-b2d8-4eb19045bc2c'::uuid,70),
('45d7acb1-ed01-446f-b7df-c464d5f58a96'::uuid,'2c8622e7-7dc2-4812-9012-599587111322'::uuid,65),
('dcf0fd7c-eaf0-44e9-9447-526b79357ece'::uuid,'539938f1-1045-4503-8ad7-b89409e5fab5'::uuid,100),
('dcf0fd7c-eaf0-44e9-9447-526b79357ece'::uuid,'481044fc-ac65-4af4-86e6-a5bbb76f0f3b'::uuid,80),
('dcf0fd7c-eaf0-44e9-9447-526b79357ece'::uuid,'35dc0ef5-6140-40d4-b2d4-a5a551852e80'::uuid,45),
('dcf0fd7c-eaf0-44e9-9447-526b79357ece'::uuid,'bd61dd7d-f24f-47e1-952a-cafebaf38118'::uuid,60),
('dcf0fd7c-eaf0-44e9-9447-526b79357ece'::uuid,'2c8622e7-7dc2-4812-9012-599587111322'::uuid,95),
('dcf0fd7c-eaf0-44e9-9447-526b79357ece'::uuid,'590f06e5-e62c-4db9-bd44-b092b3754968'::uuid,65),
('dcf0fd7c-eaf0-44e9-9447-526b79357ece'::uuid,'fd340e5a-df3f-4948-949a-01ac07c95d16'::uuid,70),
('dcf0fd7c-eaf0-44e9-9447-526b79357ece'::uuid,'0d06c144-7d8a-418d-b2d8-4eb19045bc2c'::uuid,85),
('dcf0fd7c-eaf0-44e9-9447-526b79357ece'::uuid,'9f1ca450-cd59-44d8-bbca-d728fcd41ddd'::uuid,75),
('dcf0fd7c-eaf0-44e9-9447-526b79357ece'::uuid,'cf86c1fa-7aab-4541-85ab-9e68f51876d8'::uuid,55),
('dcf0fd7c-eaf0-44e9-9447-526b79357ece'::uuid,'91ced4a0-99a5-4fd5-9772-1f48bc4a6d4f'::uuid,65),
('dcf0fd7c-eaf0-44e9-9447-526b79357ece'::uuid,'63e7420e-d026-4bc1-b347-e99445a3c654'::uuid,55),
('dcf0fd7c-eaf0-44e9-9447-526b79357ece'::uuid,'d12d54d5-75c1-42e1-9985-4a75ea07f6a8'::uuid,80),
('dcf0fd7c-eaf0-44e9-9447-526b79357ece'::uuid,'2ad80845-172a-4852-b133-46732feb0c95'::uuid,45),
('dcf0fd7c-eaf0-44e9-9447-526b79357ece'::uuid,'50a93e4f-c5de-4fc3-b4bd-504d268b71ad'::uuid,60),
('dcf0fd7c-eaf0-44e9-9447-526b79357ece'::uuid,'63962964-b426-4f0e-808e-8e861daec3f0'::uuid,60),
('e563cb8a-ac54-41b6-86d2-8c675a0f8006'::uuid,'042a4fe8-f829-4261-9906-fe3560ce7b1f'::uuid,100),
('e563cb8a-ac54-41b6-86d2-8c675a0f8006'::uuid,'471e2040-aa3a-4cb2-91ca-b0515c6a3a63'::uuid,95),
('e563cb8a-ac54-41b6-86d2-8c675a0f8006'::uuid,'dfd5f9f5-5f4b-4cd2-93bd-0e8c2db1608c'::uuid,55),
('e563cb8a-ac54-41b6-86d2-8c675a0f8006'::uuid,'efba5e02-96bf-4602-babe-ebe89dc7259d'::uuid,45),
('e563cb8a-ac54-41b6-86d2-8c675a0f8006'::uuid,'d8820224-db4d-4aff-9dbf-649c9a63e6ad'::uuid,35),
('e563cb8a-ac54-41b6-86d2-8c675a0f8006'::uuid,'564e44f4-1150-457f-8c5a-59b9cfb07569'::uuid,60),
('e563cb8a-ac54-41b6-86d2-8c675a0f8006'::uuid,'2c8622e7-7dc2-4812-9012-599587111322'::uuid,70),
('e563cb8a-ac54-41b6-86d2-8c675a0f8006'::uuid,'d12d54d5-75c1-42e1-9985-4a75ea07f6a8'::uuid,65),
('e563cb8a-ac54-41b6-86d2-8c675a0f8006'::uuid,'bd61dd7d-f24f-47e1-952a-cafebaf38118'::uuid,45),
('e563cb8a-ac54-41b6-86d2-8c675a0f8006'::uuid,'fd340e5a-df3f-4948-949a-01ac07c95d16'::uuid,50),
('e563cb8a-ac54-41b6-86d2-8c675a0f8006'::uuid,'0d06c144-7d8a-418d-b2d8-4eb19045bc2c'::uuid,60),
('e563cb8a-ac54-41b6-86d2-8c675a0f8006'::uuid,'9f1ca450-cd59-44d8-bbca-d728fcd41ddd'::uuid,70),
('e563cb8a-ac54-41b6-86d2-8c675a0f8006'::uuid,'63962964-b426-4f0e-808e-8e861daec3f0'::uuid,55),
('b5e780db-462c-45ac-8836-2c7d3e50347d'::uuid,'042a4fe8-f829-4261-9906-fe3560ce7b1f'::uuid,100),
('b5e780db-462c-45ac-8836-2c7d3e50347d'::uuid,'efba5e02-96bf-4602-babe-ebe89dc7259d'::uuid,75),
('b5e780db-462c-45ac-8836-2c7d3e50347d'::uuid,'471e2040-aa3a-4cb2-91ca-b0515c6a3a63'::uuid,90),
('b5e780db-462c-45ac-8836-2c7d3e50347d'::uuid,'d8820224-db4d-4aff-9dbf-649c9a63e6ad'::uuid,60),
('b5e780db-462c-45ac-8836-2c7d3e50347d'::uuid,'564e44f4-1150-457f-8c5a-59b9cfb07569'::uuid,65),
('b5e780db-462c-45ac-8836-2c7d3e50347d'::uuid,'aa6c6576-bade-4777-916e-f0c1564837b1'::uuid,80),
('b5e780db-462c-45ac-8836-2c7d3e50347d'::uuid,'50a93e4f-c5de-4fc3-b4bd-504d268b71ad'::uuid,70),
('b5e780db-462c-45ac-8836-2c7d3e50347d'::uuid,'2c8622e7-7dc2-4812-9012-599587111322'::uuid,55),
('b5e780db-462c-45ac-8836-2c7d3e50347d'::uuid,'2ad80845-172a-4852-b133-46732feb0c95'::uuid,35),
('b5e780db-462c-45ac-8836-2c7d3e50347d'::uuid,'bd61dd7d-f24f-47e1-952a-cafebaf38118'::uuid,40),
('b5e780db-462c-45ac-8836-2c7d3e50347d'::uuid,'63962964-b426-4f0e-808e-8e861daec3f0'::uuid,60),
('b5e780db-462c-45ac-8836-2c7d3e50347d'::uuid,'0d06c144-7d8a-418d-b2d8-4eb19045bc2c'::uuid,50)
ON CONFLICT(area_id,species_id) DO NOTHING;
END $jp$;
COMMIT;
