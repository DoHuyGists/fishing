-- Body equipment catalog; verified project qxgiisntmkiehpptjsud.
-- Existing records and files remain unchanged. Each item uses supported health_bonuses.
BEGIN;
LOCK TABLE public.items IN SHARE ROW EXCLUSIVE MODE;
WITH equipment(category,name,information,image,price,icon,data) AS (
VALUES
  ('head','Mũ chống nắng che gáy','Mũ chống nắng che gáy, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/head/neck-flap-hat.webp',50000,'👒','{"health_bonuses":{"morale":15,"vitality":10}}'::jsonb),
  ('head','Mũ đi mưa vành sau dài','Mũ đi mưa vành sau dài, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/head/rain-sou-wester.webp',50000,'👒','{"health_bonuses":{"morale":15,"vitality":10}}'::jsonb),
  ('head','Mũ lưới chống côn trùng','Mũ lưới chống côn trùng, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/head/mesh-bug-hat.webp',50000,'👒','{"health_bonuses":{"morale":15,"vitality":10}}'::jsonb),
  ('head','Mũ trùm neoprene','Mũ trùm neoprene, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/head/neoprene-hood.webp',50000,'👒','{"health_bonuses":{"morale":15,"vitality":10}}'::jsonb),
  ('head','Nón lá đi câu','Nón lá đi câu, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/head/straw-conical.webp',50000,'👒','{"health_bonuses":{"morale":15,"vitality":10}}'::jsonb),
  ('torso','Áo ghi lê nhiều túi','Áo ghi lê nhiều túi, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/torso/fishing-pocket-vest.webp',80000,'🦺','{"health_bonuses":{"energy":10,"vitality":40}}'::jsonb),
  ('torso','Áo khoác chống mưa','Áo khoác chống mưa, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/torso/waterproof-shell.webp',80000,'🦺','{"health_bonuses":{"energy":10,"vitality":40}}'::jsonb),
  ('torso','Áo chống nắng có mũ','Áo chống nắng có mũ, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/torso/sun-hoodie.webp',80000,'🦺','{"health_bonuses":{"energy":10,"vitality":40}}'::jsonb),
  ('torso','Áo sơ mi dạ kẻ','Áo sơ mi dạ kẻ, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/torso/flannel-shirt.webp',80000,'🦺','{"health_bonuses":{"energy":10,"vitality":40}}'::jsonb),
  ('torso','Áo nỉ chui đầu','Áo nỉ chui đầu, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/torso/fleece-pullover.webp',80000,'🦺','{"health_bonuses":{"energy":10,"vitality":40}}'::jsonb),
  ('legs','Quần phủ chống mưa','Quần phủ chống mưa, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/legs/rain-overtrousers.webp',60000,'👖','{"health_bonuses":{"energy":25,"vitality":15}}'::jsonb),
  ('legs','Quần tháo ống','Quần tháo ống, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/legs/convertible-trousers.webp',60000,'👖','{"health_bonuses":{"energy":25,"vitality":15}}'::jsonb),
  ('legs','Quần neoprene','Quần neoprene, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/legs/neoprene-trousers.webp',60000,'👖','{"health_bonuses":{"energy":25,"vitality":15}}'::jsonb),
  ('legs','Quần yếm chống nước','Quần yếm chống nước, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/legs/bib-overtrousers.webp',60000,'👖','{"health_bonuses":{"energy":25,"vitality":15}}'::jsonb),
  ('legs','Quần lửng qua gối','Quần lửng qua gối, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/legs/knee-breeches.webp',60000,'👖','{"health_bonuses":{"energy":25,"vitality":15}}'::jsonb),
  ('feet','Ủng cao su đi mưa','Ủng cao su đi mưa, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/feet/rubber-wellingtons.webp',65000,'🥾','{"health_bonuses":{"energy":30,"morale":10}}'::jsonb),
  ('feet','Giày lội suối đế nỉ','Giày lội suối đế nỉ, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/feet/felt-wading-boots.webp',65000,'🥾','{"health_bonuses":{"energy":30,"morale":10}}'::jsonb),
  ('feet','Ủng ngắn đi thuyền','Ủng ngắn đi thuyền, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/feet/deck-boots.webp',65000,'🥾','{"health_bonuses":{"energy":30,"morale":10}}'::jsonb),
  ('feet','Dép rọ lội nước','Dép rọ lội nước, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/feet/water-sandals.webp',65000,'🥾','{"health_bonuses":{"energy":30,"morale":10}}'::jsonb),
  ('feet','Giày nước neoprene','Giày nước neoprene, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/feet/neoprene-water-shoes.webp',65000,'🥾','{"health_bonuses":{"energy":30,"morale":10}}'::jsonb),
  ('hands','Găng cao su dài tay','Găng cao su dài tay, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/hands/rubber-gauntlets.webp',35000,'🧤','{"health_bonuses":{"energy":15,"vitality":10}}'::jsonb),
  ('hands','Găng neoprene đi câu','Găng neoprene đi câu, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/hands/neoprene-gloves.webp',35000,'🧤','{"health_bonuses":{"energy":15,"vitality":10}}'::jsonb),
  ('hands','Găng chống nắng liền ống tay','Găng chống nắng liền ống tay, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/hands/sun-sleeve-gloves.webp',35000,'🧤','{"health_bonuses":{"energy":15,"vitality":10}}'::jsonb),
  ('hands','Bao ngón tay ném cần','Bao ngón tay ném cần, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/hands/casting-finger-guard.webp',35000,'🧤','{"health_bonuses":{"energy":15,"vitality":10}}'::jsonb),
  ('hands','Găng lưới phủ cao su','Găng lưới phủ cao su, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/hands/mesh-grip-gloves.webp',35000,'🧤','{"health_bonuses":{"energy":15,"vitality":10}}'::jsonb),
  ('accessory','Bình giữ nhiệt','Bình giữ nhiệt, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/accessory/insulated-flask.webp',45000,'🎒','{"health_bonuses":{"hydration":50,"morale":10}}'::jsonb),
  ('accessory','Túi nước đeo lưng','Túi nước đeo lưng, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/accessory/hydration-pack.webp',65000,'🎒','{"health_bonuses":{"hydration":50,"energy":10}}'::jsonb),
  ('accessory','Hộp cơm dã ngoại','Hộp cơm dã ngoại, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/accessory/lunch-tin.webp',45000,'🎒','{"health_bonuses":{"nutrition":50,"morale":10}}'::jsonb),
  ('accessory','Túi đeo hông câu cá','Túi đeo hông câu cá, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/accessory/fishing-waist-pack.webp',60000,'🎒','{"health_bonuses":{"energy":20,"morale":10}}'::jsonb),
  ('accessory','Túi khô chống nước','Túi khô chống nước, phù hợp mang theo trong những chuyến câu ngoài trời.','/items/accessory/waterproof-drybag.webp',55000,'🎒','{"health_bonuses":{"vitality":15,"morale":10}}'::jsonb)
)
INSERT INTO public.items(category,name,information,image,price,icon,data,classification,"isDisabled",quantity,rpc,storage_type,updated_at)
SELECT e.category,e.name,e.information,e.image,e.price,e.icon,e.data,'body',false,1,NULL,'unique',now()
FROM equipment e
WHERE NOT EXISTS (SELECT 1 FROM public.items i WHERE i.image=e.image OR i.name=e.name);
DO $$ BEGIN
  IF (SELECT count(*) FROM public.items WHERE image IN ('/items/head/neck-flap-hat.webp','/items/head/rain-sou-wester.webp','/items/head/mesh-bug-hat.webp','/items/head/neoprene-hood.webp','/items/head/straw-conical.webp','/items/torso/fishing-pocket-vest.webp','/items/torso/waterproof-shell.webp','/items/torso/sun-hoodie.webp','/items/torso/flannel-shirt.webp','/items/torso/fleece-pullover.webp','/items/legs/rain-overtrousers.webp','/items/legs/convertible-trousers.webp','/items/legs/neoprene-trousers.webp','/items/legs/bib-overtrousers.webp','/items/legs/knee-breeches.webp','/items/feet/rubber-wellingtons.webp','/items/feet/felt-wading-boots.webp','/items/feet/deck-boots.webp','/items/feet/water-sandals.webp','/items/feet/neoprene-water-shoes.webp','/items/hands/rubber-gauntlets.webp','/items/hands/neoprene-gloves.webp','/items/hands/sun-sleeve-gloves.webp','/items/hands/casting-finger-guard.webp','/items/hands/mesh-grip-gloves.webp','/items/accessory/insulated-flask.webp','/items/accessory/hydration-pack.webp','/items/accessory/lunch-tin.webp','/items/accessory/fishing-waist-pack.webp','/items/accessory/waterproof-drybag.webp')) <> 30 THEN
    RAISE EXCEPTION 'Expected all 30 body equipment records';
  END IF;
END $$;
COMMIT;
