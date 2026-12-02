-- Additional hook catalog, batch 02, verified project qxgiisntmkiehpptjsud.
-- Keep existing hook balance: catch_rate=1, unique storage, quantity=1.
-- Idempotent by image or name; existing records remain unchanged.
BEGIN;
LOCK TABLE public.items IN SHARE ROW EXCLUSIVE MODE;
WITH hooks(name, information, image, price) AS (
VALUES
  ('Lưỡi câu đầu dẹp không khoen', 'Móc thép mảnh màu bạc, đầu dẹp để buộc dây trực tiếp.', '/items/hook/spade-end.webp', 1300),
  ('Lưỡi câu Crystal mảnh', 'Móc thép mảnh mạ niken với khúc uốn góc hẹp.', '/items/hook/crystal.webp', 1500),
  ('Lưỡi câu Kirby lệch mũi', 'Móc thép phủ đồng, mũi lệch sang bên so với thân.', '/items/hook/kirby.webp', 1700),
  ('Lưỡi câu Kendal tròn sâu', 'Móc thép đen thân dài và lòng uốn tròn sâu.', '/items/hook/kendal.webp', 1900),
  ('Lưỡi câu mũi quặp Beak', 'Móc phủ đồng có mũi quặp vào trong và thân ngắn.', '/items/hook/beak.webp', 2000),
  ('Lưỡi câu đơn thay mồi giả', 'Móc thép không gỉ có mắt lớn nằm cùng mặt phẳng thân để thay lưỡi mồi giả.', '/items/hook/inline-single.webp', 2400),
  ('Lưỡi câu khóa xoắn không chì', 'Móc thép đen lòng rộng, gắn lò xo giữ mồi và không có chì.', '/items/hook/screw-lock.webp', 2900),
  ('Lưỡi câu đôi cho mồi ếch', 'Móc đôi thân ngắn, hai mũi ngửa, dùng lắp trong mồi ếch mềm.', '/items/hook/frog-double.webp', 3100),
  ('Lưỡi câu ba siêu nhỏ không ngạnh', 'Móc ba bằng thép mảnh, ba mũi không ngạnh cho mồi giả nhỏ.', '/items/hook/micro-treble.webp', 2300),
  ('Lưỡi câu Siwash khoen hở', 'Móc thép không gỉ có khoen hở để lắp vào mồi thìa.', '/items/hook/siwash-open-eye.webp', 2500),
  ('Lưỡi jig đầu chì tròn', 'Móc jig màu đen gắn đầu chì tròn màu xám.', '/items/hook/jig-ball.webp', 3000),
  ('Lưỡi jig đầu chì bầu dục', 'Móc jig gắn đầu chì bầu dục nằm ngang.', '/items/hook/jig-football.webp', 3400),
  ('Lưỡi jig đầu nấm Ned', 'Móc jig nhỏ gắn đầu chì dạng nấm có mặt phẳng.', '/items/hook/jig-ned.webp', 3200),
  ('Lưỡi jig đầu nhọn Dart', 'Móc jig thép có đầu chì dạng nêm thuôn nhọn.', '/items/hook/jig-dart.webp', 3500),
  ('Lưỡi jig đầu cá', 'Móc jig gắn đầu chì hình cá nhỏ, phủ bạc và có mắt.', '/items/hook/jig-swimbait.webp', 3900),
  ('Lưỡi jig tungsten câu băng', 'Móc nhỏ gắn đầu tungsten tròn màu vàng, dùng câu băng.', '/items/hook/jig-tungsten.webp', 4200),
  ('Lưỡi fly jig không ngạnh', 'Móc fly thép đen, mắt nghiêng và mũi không ngạnh.', '/items/hook/fly-jig-barbless.webp', 2200),
  ('Lưỡi fly salmon thân dài', 'Móc fly thép đen thân dài, mắt vòng ngửa và khúc uốn sâu.', '/items/hook/salmon-iron.webp', 2800),
  ('Lưỡi câu Sabiki da cá', 'Móc nhỏ màu vàng gắn sợi da cá óng ánh và chỉ đỏ.', '/items/hook/sabiki-fly.webp', 2600),
  ('Lưỡi vương miện câu mực', 'Chùm kim thép không ngạnh xếp vòng quanh trục, dùng cho mồi câu mực.', '/items/hook/squid-crown.webp', 4500)
)
INSERT INTO public.items(category,name,information,image,"isDisabled",icon,quantity,price,classification,rpc,data,storage_type,updated_at)
SELECT 'hook',h.name,h.information,h.image,false,'🪝',1,h.price,'fishing',NULL,
 '{"catch_rate":1}'::jsonb,'unique',now()
FROM hooks h
WHERE NOT EXISTS (SELECT 1 FROM public.items i WHERE i.image=h.image OR i.name=h.name);
DO $$
BEGIN
 IF (SELECT count(*) FROM public.items WHERE image IN ('/items/hook/spade-end.webp','/items/hook/crystal.webp','/items/hook/kirby.webp','/items/hook/kendal.webp','/items/hook/beak.webp','/items/hook/inline-single.webp','/items/hook/screw-lock.webp','/items/hook/frog-double.webp','/items/hook/micro-treble.webp','/items/hook/siwash-open-eye.webp','/items/hook/jig-ball.webp','/items/hook/jig-football.webp','/items/hook/jig-ned.webp','/items/hook/jig-dart.webp','/items/hook/jig-swimbait.webp','/items/hook/jig-tungsten.webp','/items/hook/fly-jig-barbless.webp','/items/hook/salmon-iron.webp','/items/hook/sabiki-fly.webp','/items/hook/squid-crown.webp')) <> 20 THEN
  RAISE EXCEPTION 'Expected exactly 20 generated hook records for batch 02';
 END IF;
END $$;
COMMIT;
