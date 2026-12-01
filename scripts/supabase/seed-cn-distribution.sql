-- CN memberships; project_ref qxgiisntmkiehpptjsud.
-- Run after area creation is approved and all 23 species are promoted.
-- 79 memberships, 28 distinct fish. Relative weights are gameplay choices.
BEGIN;
SET LOCAL lock_timeout='10s';
LOCK TABLE public.species,public.species_in_area,public.fishing_areas IN SHARE ROW EXCLUSIVE MODE;
DO $cn$
BEGIN
IF (SELECT count(*) FROM public.fishing_areas WHERE country_id='a4b96157-0f9f-4431-9d02-3522378b3773'::uuid AND scene_path IN ('/area/CN/Qiandao Lake','/area/CN/Wanfeng Lake','/area/CN/Poyang Lake','/area/CN/Dongting Lake','/area/CN/Kanas Lake','/area/CN/Fuxian Lake','/area/CN/Danjiangkou Reservoir','/area/CN/Heilongjiang River','/area/CN/Yarlung Tsangpo River','/area/CN/Zhoushan Archipelago'))<>10 THEN RAISE EXCEPTION 'Missing CN areas'; END IF;
IF (SELECT count(*) FROM public.species WHERE id IN ('18506333-0d67-482c-891e-09dd7f4ec657'::uuid,'1cfd2ed0-8cd5-46b6-941f-78105daf614a'::uuid,'0708d77b-603b-4d83-a195-b13f4c8265ef'::uuid,'f9a0802a-b709-4019-902d-ce2ba7954edf'::uuid,'6e98c402-cd60-47b1-a1ca-842d8ebba8dc'::uuid,'f7517906-9b87-42fb-9468-20988e0b8454'::uuid,'de18d2f5-ddb9-4455-aff8-7a679f6624f8'::uuid,'cf6652ef-571d-4006-8ae0-1718ca4f2e79'::uuid,'de6080e8-811e-48a2-afb3-f6dce7c80c76'::uuid,'70234987-b04a-4a9e-a9fd-833ce59e8a86'::uuid,'12ddaf6d-fa97-4ea3-9d74-effd4b7c7e92'::uuid,'9aa79565-5a8a-4ad3-9214-73f86609070f'::uuid,'b7ace158-2798-4800-9b99-065e01ca5fad'::uuid,'4823dcd7-a184-4e3c-a240-bbfd4c0e76d7'::uuid,'b7fa52b8-f801-4a75-9ecd-399f71ecd35d'::uuid,'4a2f02c5-85d9-430c-b0e2-2baa638b7bc7'::uuid,'c5747832-0b94-41c5-9dd2-087b949e3e5a'::uuid,'d49d1383-22ae-4ca7-b8e4-5283e285fcb9'::uuid,'f8c588d0-d455-4b9a-9bba-f6f1a432f8f7'::uuid,'64063763-fd71-4dfa-ba22-7400b0383ca4'::uuid,'4c4fdc8c-4cda-43ea-8eee-5872721e9161'::uuid,'cd2f0f90-0ff0-467b-80c5-ac19233e404a'::uuid,'b2ee429a-6102-4d0a-91b1-7f0ad8158520'::uuid,'2ad80845-172a-4852-b133-46732feb0c95'::uuid,'ca3b88ce-e288-4d75-b5ab-7975c143a96d'::uuid,'11b2b16a-b3bc-45c1-9725-75858c8f7bdf'::uuid,'8da3e154-24be-4ddc-b643-599e1c3d3f2c'::uuid,'bcf82d83-f79d-4882-8400-845fdbb57319'::uuid))<>28 THEN RAISE EXCEPTION 'Missing CN species'; END IF;
UPDATE public.species SET location=concat_ws(',',nullif(btrim(location),''),'CN')
WHERE id IN ('2ad80845-172a-4852-b133-46732feb0c95'::uuid,'ca3b88ce-e288-4d75-b5ab-7975c143a96d'::uuid,'11b2b16a-b3bc-45c1-9725-75858c8f7bdf'::uuid,'8da3e154-24be-4ddc-b643-599e1c3d3f2c'::uuid,'bcf82d83-f79d-4882-8400-845fdbb57319'::uuid) AND NOT ('CN'=ANY(string_to_array(replace(coalesce(location,''),' ',''),',')));
WITH input AS (
SELECT * FROM jsonb_to_recordset($memberships$[
  {
    "scene_path": "/area/CN/Qiandao Lake",
    "species_id": "0708d77b-603b-4d83-a195-b13f4c8265ef",
    "weight_rate": 100
  },
  {
    "scene_path": "/area/CN/Qiandao Lake",
    "species_id": "f9a0802a-b709-4019-902d-ce2ba7954edf",
    "weight_rate": 95
  },
  {
    "scene_path": "/area/CN/Qiandao Lake",
    "species_id": "18506333-0d67-482c-891e-09dd7f4ec657",
    "weight_rate": 65
  },
  {
    "scene_path": "/area/CN/Qiandao Lake",
    "species_id": "1cfd2ed0-8cd5-46b6-941f-78105daf614a",
    "weight_rate": 35
  },
  {
    "scene_path": "/area/CN/Qiandao Lake",
    "species_id": "6e98c402-cd60-47b1-a1ca-842d8ebba8dc",
    "weight_rate": 60
  },
  {
    "scene_path": "/area/CN/Qiandao Lake",
    "species_id": "f7517906-9b87-42fb-9468-20988e0b8454",
    "weight_rate": 45
  },
  {
    "scene_path": "/area/CN/Qiandao Lake",
    "species_id": "de18d2f5-ddb9-4455-aff8-7a679f6624f8",
    "weight_rate": 65
  },
  {
    "scene_path": "/area/CN/Qiandao Lake",
    "species_id": "cf6652ef-571d-4006-8ae0-1718ca4f2e79",
    "weight_rate": 70
  },
  {
    "scene_path": "/area/CN/Qiandao Lake",
    "species_id": "8da3e154-24be-4ddc-b643-599e1c3d3f2c",
    "weight_rate": 75
  },
  {
    "scene_path": "/area/CN/Wanfeng Lake",
    "species_id": "0708d77b-603b-4d83-a195-b13f4c8265ef",
    "weight_rate": 90
  },
  {
    "scene_path": "/area/CN/Wanfeng Lake",
    "species_id": "f9a0802a-b709-4019-902d-ce2ba7954edf",
    "weight_rate": 90
  },
  {
    "scene_path": "/area/CN/Wanfeng Lake",
    "species_id": "18506333-0d67-482c-891e-09dd7f4ec657",
    "weight_rate": 85
  },
  {
    "scene_path": "/area/CN/Wanfeng Lake",
    "species_id": "1cfd2ed0-8cd5-46b6-941f-78105daf614a",
    "weight_rate": 30
  },
  {
    "scene_path": "/area/CN/Wanfeng Lake",
    "species_id": "6e98c402-cd60-47b1-a1ca-842d8ebba8dc",
    "weight_rate": 75
  },
  {
    "scene_path": "/area/CN/Wanfeng Lake",
    "species_id": "f7517906-9b87-42fb-9468-20988e0b8454",
    "weight_rate": 40
  },
  {
    "scene_path": "/area/CN/Wanfeng Lake",
    "species_id": "de18d2f5-ddb9-4455-aff8-7a679f6624f8",
    "weight_rate": 80
  },
  {
    "scene_path": "/area/CN/Wanfeng Lake",
    "species_id": "cf6652ef-571d-4006-8ae0-1718ca4f2e79",
    "weight_rate": 65
  },
  {
    "scene_path": "/area/CN/Wanfeng Lake",
    "species_id": "8da3e154-24be-4ddc-b643-599e1c3d3f2c",
    "weight_rate": 90
  },
  {
    "scene_path": "/area/CN/Wanfeng Lake",
    "species_id": "2ad80845-172a-4852-b133-46732feb0c95",
    "weight_rate": 45
  },
  {
    "scene_path": "/area/CN/Poyang Lake",
    "species_id": "0708d77b-603b-4d83-a195-b13f4c8265ef",
    "weight_rate": 75
  },
  {
    "scene_path": "/area/CN/Poyang Lake",
    "species_id": "f9a0802a-b709-4019-902d-ce2ba7954edf",
    "weight_rate": 85
  },
  {
    "scene_path": "/area/CN/Poyang Lake",
    "species_id": "18506333-0d67-482c-891e-09dd7f4ec657",
    "weight_rate": 100
  },
  {
    "scene_path": "/area/CN/Poyang Lake",
    "species_id": "1cfd2ed0-8cd5-46b6-941f-78105daf614a",
    "weight_rate": 50
  },
  {
    "scene_path": "/area/CN/Poyang Lake",
    "species_id": "6e98c402-cd60-47b1-a1ca-842d8ebba8dc",
    "weight_rate": 95
  },
  {
    "scene_path": "/area/CN/Poyang Lake",
    "species_id": "f7517906-9b87-42fb-9468-20988e0b8454",
    "weight_rate": 60
  },
  {
    "scene_path": "/area/CN/Poyang Lake",
    "species_id": "de18d2f5-ddb9-4455-aff8-7a679f6624f8",
    "weight_rate": 85
  },
  {
    "scene_path": "/area/CN/Poyang Lake",
    "species_id": "cf6652ef-571d-4006-8ae0-1718ca4f2e79",
    "weight_rate": 80
  },
  {
    "scene_path": "/area/CN/Poyang Lake",
    "species_id": "de6080e8-811e-48a2-afb3-f6dce7c80c76",
    "weight_rate": 75
  },
  {
    "scene_path": "/area/CN/Poyang Lake",
    "species_id": "8da3e154-24be-4ddc-b643-599e1c3d3f2c",
    "weight_rate": 100
  },
  {
    "scene_path": "/area/CN/Poyang Lake",
    "species_id": "2ad80845-172a-4852-b133-46732feb0c95",
    "weight_rate": 55
  },
  {
    "scene_path": "/area/CN/Dongting Lake",
    "species_id": "0708d77b-603b-4d83-a195-b13f4c8265ef",
    "weight_rate": 85
  },
  {
    "scene_path": "/area/CN/Dongting Lake",
    "species_id": "f9a0802a-b709-4019-902d-ce2ba7954edf",
    "weight_rate": 90
  },
  {
    "scene_path": "/area/CN/Dongting Lake",
    "species_id": "18506333-0d67-482c-891e-09dd7f4ec657",
    "weight_rate": 95
  },
  {
    "scene_path": "/area/CN/Dongting Lake",
    "species_id": "1cfd2ed0-8cd5-46b6-941f-78105daf614a",
    "weight_rate": 60
  },
  {
    "scene_path": "/area/CN/Dongting Lake",
    "species_id": "6e98c402-cd60-47b1-a1ca-842d8ebba8dc",
    "weight_rate": 95
  },
  {
    "scene_path": "/area/CN/Dongting Lake",
    "species_id": "f7517906-9b87-42fb-9468-20988e0b8454",
    "weight_rate": 65
  },
  {
    "scene_path": "/area/CN/Dongting Lake",
    "species_id": "de18d2f5-ddb9-4455-aff8-7a679f6624f8",
    "weight_rate": 90
  },
  {
    "scene_path": "/area/CN/Dongting Lake",
    "species_id": "cf6652ef-571d-4006-8ae0-1718ca4f2e79",
    "weight_rate": 85
  },
  {
    "scene_path": "/area/CN/Dongting Lake",
    "species_id": "de6080e8-811e-48a2-afb3-f6dce7c80c76",
    "weight_rate": 100
  },
  {
    "scene_path": "/area/CN/Dongting Lake",
    "species_id": "b2ee429a-6102-4d0a-91b1-7f0ad8158520",
    "weight_rate": 25
  },
  {
    "scene_path": "/area/CN/Dongting Lake",
    "species_id": "8da3e154-24be-4ddc-b643-599e1c3d3f2c",
    "weight_rate": 100
  },
  {
    "scene_path": "/area/CN/Dongting Lake",
    "species_id": "2ad80845-172a-4852-b133-46732feb0c95",
    "weight_rate": 65
  },
  {
    "scene_path": "/area/CN/Kanas Lake",
    "species_id": "70234987-b04a-4a9e-a9fd-833ce59e8a86",
    "weight_rate": 15
  },
  {
    "scene_path": "/area/CN/Kanas Lake",
    "species_id": "12ddaf6d-fa97-4ea3-9d74-effd4b7c7e92",
    "weight_rate": 75
  },
  {
    "scene_path": "/area/CN/Kanas Lake",
    "species_id": "11b2b16a-b3bc-45c1-9725-75858c8f7bdf",
    "weight_rate": 55
  },
  {
    "scene_path": "/area/CN/Kanas Lake",
    "species_id": "ca3b88ce-e288-4d75-b5ab-7975c143a96d",
    "weight_rate": 90
  },
  {
    "scene_path": "/area/CN/Fuxian Lake",
    "species_id": "d49d1383-22ae-4ca7-b8e4-5283e285fcb9",
    "weight_rate": 100
  },
  {
    "scene_path": "/area/CN/Fuxian Lake",
    "species_id": "6e98c402-cd60-47b1-a1ca-842d8ebba8dc",
    "weight_rate": 80
  },
  {
    "scene_path": "/area/CN/Fuxian Lake",
    "species_id": "8da3e154-24be-4ddc-b643-599e1c3d3f2c",
    "weight_rate": 70
  },
  {
    "scene_path": "/area/CN/Fuxian Lake",
    "species_id": "18506333-0d67-482c-891e-09dd7f4ec657",
    "weight_rate": 55
  },
  {
    "scene_path": "/area/CN/Fuxian Lake",
    "species_id": "0708d77b-603b-4d83-a195-b13f4c8265ef",
    "weight_rate": 60
  },
  {
    "scene_path": "/area/CN/Fuxian Lake",
    "species_id": "f9a0802a-b709-4019-902d-ce2ba7954edf",
    "weight_rate": 65
  },
  {
    "scene_path": "/area/CN/Danjiangkou Reservoir",
    "species_id": "0708d77b-603b-4d83-a195-b13f4c8265ef",
    "weight_rate": 85
  },
  {
    "scene_path": "/area/CN/Danjiangkou Reservoir",
    "species_id": "f9a0802a-b709-4019-902d-ce2ba7954edf",
    "weight_rate": 90
  },
  {
    "scene_path": "/area/CN/Danjiangkou Reservoir",
    "species_id": "18506333-0d67-482c-891e-09dd7f4ec657",
    "weight_rate": 75
  },
  {
    "scene_path": "/area/CN/Danjiangkou Reservoir",
    "species_id": "1cfd2ed0-8cd5-46b6-941f-78105daf614a",
    "weight_rate": 45
  },
  {
    "scene_path": "/area/CN/Danjiangkou Reservoir",
    "species_id": "6e98c402-cd60-47b1-a1ca-842d8ebba8dc",
    "weight_rate": 75
  },
  {
    "scene_path": "/area/CN/Danjiangkou Reservoir",
    "species_id": "f7517906-9b87-42fb-9468-20988e0b8454",
    "weight_rate": 80
  },
  {
    "scene_path": "/area/CN/Danjiangkou Reservoir",
    "species_id": "de18d2f5-ddb9-4455-aff8-7a679f6624f8",
    "weight_rate": 85
  },
  {
    "scene_path": "/area/CN/Danjiangkou Reservoir",
    "species_id": "cf6652ef-571d-4006-8ae0-1718ca4f2e79",
    "weight_rate": 100
  },
  {
    "scene_path": "/area/CN/Danjiangkou Reservoir",
    "species_id": "8da3e154-24be-4ddc-b643-599e1c3d3f2c",
    "weight_rate": 90
  },
  {
    "scene_path": "/area/CN/Danjiangkou Reservoir",
    "species_id": "2ad80845-172a-4852-b133-46732feb0c95",
    "weight_rate": 50
  },
  {
    "scene_path": "/area/CN/Heilongjiang River",
    "species_id": "9aa79565-5a8a-4ad3-9214-73f86609070f",
    "weight_rate": 65
  },
  {
    "scene_path": "/area/CN/Heilongjiang River",
    "species_id": "b7ace158-2798-4800-9b99-065e01ca5fad",
    "weight_rate": 75
  },
  {
    "scene_path": "/area/CN/Heilongjiang River",
    "species_id": "12ddaf6d-fa97-4ea3-9d74-effd4b7c7e92",
    "weight_rate": 70
  },
  {
    "scene_path": "/area/CN/Heilongjiang River",
    "species_id": "70234987-b04a-4a9e-a9fd-833ce59e8a86",
    "weight_rate": 15
  },
  {
    "scene_path": "/area/CN/Heilongjiang River",
    "species_id": "6e98c402-cd60-47b1-a1ca-842d8ebba8dc",
    "weight_rate": 85
  },
  {
    "scene_path": "/area/CN/Heilongjiang River",
    "species_id": "8da3e154-24be-4ddc-b643-599e1c3d3f2c",
    "weight_rate": 95
  },
  {
    "scene_path": "/area/CN/Heilongjiang River",
    "species_id": "2ad80845-172a-4852-b133-46732feb0c95",
    "weight_rate": 80
  },
  {
    "scene_path": "/area/CN/Heilongjiang River",
    "species_id": "11b2b16a-b3bc-45c1-9725-75858c8f7bdf",
    "weight_rate": 50
  },
  {
    "scene_path": "/area/CN/Yarlung Tsangpo River",
    "species_id": "4823dcd7-a184-4e3c-a240-bbfd4c0e76d7",
    "weight_rate": 90
  },
  {
    "scene_path": "/area/CN/Yarlung Tsangpo River",
    "species_id": "b7fa52b8-f801-4a75-9ecd-399f71ecd35d",
    "weight_rate": 80
  },
  {
    "scene_path": "/area/CN/Yarlung Tsangpo River",
    "species_id": "4a2f02c5-85d9-430c-b0e2-2baa638b7bc7",
    "weight_rate": 100
  },
  {
    "scene_path": "/area/CN/Yarlung Tsangpo River",
    "species_id": "c5747832-0b94-41c5-9dd2-087b949e3e5a",
    "weight_rate": 30
  },
  {
    "scene_path": "/area/CN/Zhoushan Archipelago",
    "species_id": "f8c588d0-d455-4b9a-9bba-f6f1a432f8f7",
    "weight_rate": 100
  },
  {
    "scene_path": "/area/CN/Zhoushan Archipelago",
    "species_id": "64063763-fd71-4dfa-ba22-7400b0383ca4",
    "weight_rate": 55
  },
  {
    "scene_path": "/area/CN/Zhoushan Archipelago",
    "species_id": "4c4fdc8c-4cda-43ea-8eee-5872721e9161",
    "weight_rate": 85
  },
  {
    "scene_path": "/area/CN/Zhoushan Archipelago",
    "species_id": "cd2f0f90-0ff0-467b-80c5-ac19233e404a",
    "weight_rate": 40
  },
  {
    "scene_path": "/area/CN/Zhoushan Archipelago",
    "species_id": "bcf82d83-f79d-4882-8400-845fdbb57319",
    "weight_rate": 70
  }
]$memberships$::jsonb)
AS x(scene_path text,species_id uuid,weight_rate integer)
)
INSERT INTO public.species_in_area(area_id,species_id,weight_rate)
SELECT a.id,i.species_id,i.weight_rate FROM input i
JOIN public.fishing_areas a ON a.scene_path=i.scene_path AND a.country_id='a4b96157-0f9f-4431-9d02-3522378b3773'::uuid
ON CONFLICT(area_id,species_id) DO NOTHING;
IF (SELECT count(*) FROM public.species_in_area sa JOIN public.fishing_areas a ON a.id=sa.area_id
WHERE a.country_id='a4b96157-0f9f-4431-9d02-3522378b3773'::uuid AND a.scene_path IN ('/area/CN/Qiandao Lake','/area/CN/Wanfeng Lake','/area/CN/Poyang Lake','/area/CN/Dongting Lake','/area/CN/Kanas Lake','/area/CN/Fuxian Lake','/area/CN/Danjiangkou Reservoir','/area/CN/Heilongjiang River','/area/CN/Yarlung Tsangpo River','/area/CN/Zhoushan Archipelago'))<>79 THEN RAISE EXCEPTION 'Unexpected membership count'; END IF;
END $cn$;
COMMIT;
