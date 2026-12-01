-- Generated JP WebP image paths; project_ref qxgiisntmkiehpptjsud.
-- Prompt set and validation: output/jp-fish-image-manifest.json
BEGIN;
DO $jp_images$
DECLARE changed integer;
BEGIN
WITH expected(id,image) AS (VALUES ('63e7420e-d026-4bc1-b347-e99445a3c654'::uuid,'/fish/JP/Acheilognathus-rhombeus.webp'),
('2ad80845-172a-4852-b133-46732feb0c95'::uuid,'/fish/JP/Amur-catfish.webp'),
('042a4fe8-f829-4261-9906-fe3560ce7b1f'::uuid,'/fish/JP/Ayu-sweetfish.webp'),
('471e2040-aa3a-4cb2-91ca-b0515c6a3a63'::uuid,'/fish/JP/Big-scaled-redfin.webp'),
('2c8622e7-7dc2-4812-9012-599587111322'::uuid,'/fish/JP/Carassius-langsdorfii.webp'),
('63962964-b426-4f0e-808e-8e861daec3f0'::uuid,'/fish/JP/Cobitis-biwae.webp'),
('50a93e4f-c5de-4fc3-b4bd-504d268b71ad'::uuid,'/fish/JP/Dark-chub.webp'),
('d12d54d5-75c1-42e1-9985-4a75ea07f6a8'::uuid,'/fish/JP/Gnathopogon-elongatus.webp'),
('0d06c144-7d8a-418d-b2d8-4eb19045bc2c'::uuid,'/fish/JP/Gymnogobius-urotaenia.webp'),
('bd61dd7d-f24f-47e1-952a-cafebaf38118'::uuid,'/fish/JP/Japanese-eel.webp'),
('564e44f4-1150-457f-8c5a-59b9cfb07569'::uuid,'/fish/JP/Japanese-fluvial-sculpin.webp'),
('67fb8ab0-cbef-477a-bbe2-dca655cf1712'::uuid,'/fish/JP/Japanese-huchen.webp'),
('fd340e5a-df3f-4948-949a-01ac07c95d16'::uuid,'/fish/JP/Japanese-rice-fish.webp'),
('590f06e5-e62c-4db9-bd44-b092b3754968'::uuid,'/fish/JP/Japanese-white-crucian-carp.webp'),
('efba5e02-96bf-4602-babe-ebe89dc7259d'::uuid,'/fish/JP/Masu-salmon.webp'),
('cf86c1fa-7aab-4541-85ab-9e68f51876d8'::uuid,'/fish/JP/Odontobutis-obscurus.webp'),
('dfd5f9f5-5f4b-4cd2-93bd-0e8c2db1608c'::uuid,'/fish/JP/Pacific-redfin.webp'),
('cd8cf9e0-2f73-4b3d-b329-114c0993d524'::uuid,'/fish/JP/Pond-smelt.webp'),
('aa6c6576-bade-4777-916e-f0c1564837b1'::uuid,'/fish/JP/Rhinogobius-flumineus.webp'),
('9f1ca450-cd59-44d8-bbca-d728fcd41ddd'::uuid,'/fish/JP/Rhinogobius-nagoyae.webp'),
('91ced4a0-99a5-4fd5-9772-1f48bc4a6d4f'::uuid,'/fish/JP/Tanakia-lanceolata.webp'),
('d8820224-db4d-4aff-9dbf-649c9a63e6ad'::uuid,'/fish/JP/Whitespotted-char.webp'),
('35dc0ef5-6140-40d4-b2d4-a5a551852e80'::uuid,'/fish/JP/Japanese-seabass.webp'),
('481044fc-ac65-4af4-86e6-a5bbb76f0f3b'::uuid,'/fish/JP/Japanese-icefish.webp'),
('539938f1-1045-4503-8ad7-b89409e5fab5'::uuid,'/fish/JP/Japanese-smelt.webp'),
('75048781-12a9-4412-a788-f262ee89ce67'::uuid,'/fish/JP/Giant-mottled-eel.webp'))
UPDATE public.species s SET image=e.image FROM expected e
WHERE s.id=e.id AND s.location='JP' AND (s.image IS NULL OR s.image=e.image);
GET DIAGNOSTICS changed=ROW_COUNT;
IF changed<>26 THEN RAISE EXCEPTION 'Expected 26 image assignments, got %',changed; END IF;
END $jp_images$;
COMMIT;
