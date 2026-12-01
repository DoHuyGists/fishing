-- CN species promotion; project_ref qxgiisntmkiehpptjsud verified against .env.
-- Explicitly requested by user. Backup: output/cn/database-backup-20261201.json.
-- Run only after all 23 referenced WebP files have passed alpha/decode validation.
BEGIN;
SET LOCAL lock_timeout='10s';
LOCK TABLE public.species_in_vault, public.species IN SHARE ROW EXCLUSIVE MODE;
DO $cn$
DECLARE ids uuid[] := ARRAY['18506333-0d67-482c-891e-09dd7f4ec657'::uuid,'1cfd2ed0-8cd5-46b6-941f-78105daf614a'::uuid,'0708d77b-603b-4d83-a195-b13f4c8265ef'::uuid,'f9a0802a-b709-4019-902d-ce2ba7954edf'::uuid,'6e98c402-cd60-47b1-a1ca-842d8ebba8dc'::uuid,'f7517906-9b87-42fb-9468-20988e0b8454'::uuid,'de18d2f5-ddb9-4455-aff8-7a679f6624f8'::uuid,'cf6652ef-571d-4006-8ae0-1718ca4f2e79'::uuid,'de6080e8-811e-48a2-afb3-f6dce7c80c76'::uuid,'70234987-b04a-4a9e-a9fd-833ce59e8a86'::uuid,'12ddaf6d-fa97-4ea3-9d74-effd4b7c7e92'::uuid,'9aa79565-5a8a-4ad3-9214-73f86609070f'::uuid,'b7ace158-2798-4800-9b99-065e01ca5fad'::uuid,'4823dcd7-a184-4e3c-a240-bbfd4c0e76d7'::uuid,'b7fa52b8-f801-4a75-9ecd-399f71ecd35d'::uuid,'4a2f02c5-85d9-430c-b0e2-2baa638b7bc7'::uuid,'c5747832-0b94-41c5-9dd2-087b949e3e5a'::uuid,'d49d1383-22ae-4ca7-b8e4-5283e285fcb9'::uuid,'f8c588d0-d455-4b9a-9bba-f6f1a432f8f7'::uuid,'64063763-fd71-4dfa-ba22-7400b0383ca4'::uuid,'4c4fdc8c-4cda-43ea-8eee-5872721e9161'::uuid,'cd2f0f90-0ff0-467b-80c5-ac19233e404a'::uuid,'b2ee429a-6102-4d0a-91b1-7f0ad8158520'::uuid];
BEGIN
IF (SELECT count(*) FROM (SELECT id FROM public.species_in_vault WHERE id=ANY(ids) UNION SELECT id FROM public.species WHERE id=ANY(ids)) u)<>23 THEN RAISE EXCEPTION 'Missing source species'; END IF;
IF EXISTS(SELECT 1 FROM public.species WHERE id=ANY(ids) AND location IS DISTINCT FROM 'CN') THEN RAISE EXCEPTION 'Unexpected species ID collision'; END IF;
INSERT INTO public.species
SELECT (jsonb_populate_record(NULL::public.species, to_jsonb(v)||jsonb_build_object(
'location','CN',
'image','/fish/CN/'||replace(v.name,' ','-')||'.webp',
'fish_type',CASE WHEN v.id=ANY(ARRAY['f8c588d0-d455-4b9a-9bba-f6f1a432f8f7'::uuid,'64063763-fd71-4dfa-ba22-7400b0383ca4'::uuid,'4c4fdc8c-4cda-43ea-8eee-5872721e9161'::uuid,'cd2f0f90-0ff0-467b-80c5-ac19233e404a'::uuid]) THEN 'salt_water' ELSE v.fish_type END))).*
FROM public.species_in_vault v WHERE v.id=ANY(ids)
ON CONFLICT(id) DO NOTHING;
IF (SELECT count(*) FROM public.species WHERE id=ANY(ids) AND location='CN' AND image='/fish/CN/'||replace(name,' ','-')||'.webp')<>23 THEN RAISE EXCEPTION 'Promotion incomplete'; END IF;
IF EXISTS(SELECT 1 FROM public.species_in_vault v JOIN public.species s USING(id) WHERE v.id=ANY(ids)
AND (to_jsonb(s)-'location'-'image'-'fish_type') IS DISTINCT FROM (to_jsonb(v)-'location'-'image'-'fish_type'))
THEN RAISE EXCEPTION 'Source gameplay fields changed'; END IF;
DELETE FROM public.species_in_vault WHERE id=ANY(ids);
END $cn$;
COMMIT;
