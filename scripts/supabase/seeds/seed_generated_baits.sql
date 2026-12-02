-- Generated bait catalog for verified project qxgiisntmkiehpptjsud.
-- One item per purchase; stack storage; fish_type matches public.species.
-- Re-running preserves existing records with the same image or name.
BEGIN;
LOCK TABLE public.items IN SHARE ROW EXCLUSIVE MODE;
WITH baits(name, information, image, price, fish_type) AS (
VALUES
  ('Mồi dòi trắng', 'Dòi trắng mềm, dùng làm mồi tự nhiên cho cá nước ngọt.', '/items/bait/maggots.webp', 900, 'fresh_water'),
  ('Mồi sâu gạo', 'Sâu gạo vàng có thân đốt, dùng câu cá nước ngọt.', '/items/bait/mealworm.webp', 1000, 'fresh_water'),
  ('Mồi trùn huyết', 'Trùn huyết đỏ nhỏ, phù hợp làm mồi ở ao hồ nước ngọt.', '/items/bait/bloodworms.webp', 1200, 'fresh_water'),
  ('Mồi giun biển', 'Giun biển có lông tơ hai bên thân, dùng làm mồi câu biển.', '/items/bait/ragworm.webp', 1800, 'salt_water'),
  ('Mồi đỉa', 'Đỉa nước ngọt thân mềm, dùng làm mồi tự nhiên.', '/items/bait/leech.webp', 1500, 'fresh_water'),
  ('Mồi nhộng tằm', 'Nhộng tằm màu vàng nâu, dùng làm mồi câu nước ngọt.', '/items/bait/silkworm-pupae.webp', 1400, 'fresh_water'),
  ('Mồi trứng kiến', 'Trứng kiến trắng ngà, dùng làm mồi tự nhiên ở ao hồ.', '/items/bait/ant-eggs.webp', 1300, 'fresh_water'),
  ('Mồi ốc nước ngọt', 'Ốc nước ngọt vỏ xoắn, dùng làm mồi câu cá ăn đáy.', '/items/bait/freshwater-snail.webp', 1600, 'fresh_water'),
  ('Mồi thịt vẹm', 'Thịt vẹm mềm màu cam, dùng làm mồi câu biển.', '/items/bait/mussel.webp', 1900, 'salt_water'),
  ('Mồi nghêu', 'Thịt nghêu trong vỏ có gân, dùng làm mồi câu biển.', '/items/bait/clam.webp', 1700, 'salt_water'),
  ('Mồi nhuyễn thể krill', 'Nhuyễn thể krill nhỏ màu hồng, dùng làm mồi câu biển.', '/items/bait/krill.webp', 2000, 'salt_water'),
  ('Mồi bắp ngọt', 'Hạt bắp ngọt vàng, dùng làm mồi câu cá nước ngọt.', '/items/bait/sweetcorn.webp', 1000, 'fresh_water'),
  ('Mồi ruột bánh mì', 'Ruột bánh mì trắng mềm, dùng làm mồi câu nước ngọt.', '/items/bait/bread.webp', 700, 'fresh_water'),
  ('Mồi bột nhào', 'Bột nhào kết dính thành viên nhỏ, dùng làm mồi câu nước ngọt.', '/items/bait/dough.webp', 1100, 'fresh_water'),
  ('Mồi boilie', 'Mồi boilie dạng viên tròn, dùng câu cá nước ngọt.', '/items/bait/boilies.webp', 2200, 'fresh_water'),
  ('Mồi củ chufa', 'Củ chufa ngâm có vỏ nhăn, dùng làm mồi câu nước ngọt.', '/items/bait/tiger-nuts.webp', 1800, 'fresh_water'),
  ('Mồi phô mai', 'Phô mai cắt khối nhỏ, dùng làm mồi câu nước ngọt.', '/items/bait/cheese.webp', 1400, 'fresh_water'),
  ('Mồi gan gà', 'Gan gà cắt miếng mềm, dùng làm mồi câu cá nước ngọt.', '/items/bait/chicken-liver.webp', 1600, 'fresh_water'),
  ('Mồi sâu sáp', 'Sâu sáp trắng kem, dùng làm mồi tự nhiên ở ao hồ.', '/items/bait/waxworm.webp', 1100, 'fresh_water'),
  ('Mồi ấu trùng bọ cánh lông', 'Ấu trùng bọ cánh lông trong tổ vụn cát, dùng làm mồi nước ngọt.', '/items/bait/caddisfly-larva.webp', 1500, 'fresh_water')
)
INSERT INTO public.items(category,name,information,image,"isDisabled",icon,quantity,price,classification,rpc,data,storage_type,updated_at)
SELECT 'bait',b.name,b.information,b.image,false,'🪱',1,b.price,'fishing',NULL,
 jsonb_build_object('fish_type',jsonb_build_array(b.fish_type)),'stack',now()
FROM baits b
WHERE NOT EXISTS (SELECT 1 FROM public.items i WHERE i.image=b.image OR i.name=b.name);
DO $$
BEGIN
 IF (SELECT count(*) FROM public.items WHERE image IN ('/items/bait/maggots.webp','/items/bait/mealworm.webp','/items/bait/bloodworms.webp','/items/bait/ragworm.webp','/items/bait/leech.webp','/items/bait/silkworm-pupae.webp','/items/bait/ant-eggs.webp','/items/bait/freshwater-snail.webp','/items/bait/mussel.webp','/items/bait/clam.webp','/items/bait/krill.webp','/items/bait/sweetcorn.webp','/items/bait/bread.webp','/items/bait/dough.webp','/items/bait/boilies.webp','/items/bait/tiger-nuts.webp','/items/bait/cheese.webp','/items/bait/chicken-liver.webp','/items/bait/waxworm.webp','/items/bait/caddisfly-larva.webp')) <> 20 THEN
  RAISE EXCEPTION 'Expected exactly 20 generated bait records';
 END IF;
END $$;
COMMIT;

