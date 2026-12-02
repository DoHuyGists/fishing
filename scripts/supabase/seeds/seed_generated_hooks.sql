-- Generated hook catalog for verified project qxgiisntmkiehpptjsud.
-- Match existing hook configuration: catch_rate=1, unique storage, one per purchase.
-- Re-running preserves records with the same name or image.
BEGIN;
LOCK TABLE public.items IN SHARE ROW EXCLUSIVE MODE;
WITH hooks(name, information, image, price) AS (
VALUES
  ('Lưỡi câu Aberdeen thân dài', 'Móc thép mảnh phủ đồng, thân dài và lòng móc hẹp.', '/items/hook/aberdeen.webp', 1400),
  ('Lưỡi câu giữ mồi hai ngạnh', 'Móc thép carbon có hai ngạnh nhỏ trên thân để giữ mồi.', '/items/hook/baitholder.webp', 1600),
  ('Lưỡi câu Siwash mắt lớn', 'Móc đơn bằng thép không gỉ, mắt lớn và thân thẳng.', '/items/hook/siwash.webp', 2200),
  ('Lưỡi câu Octopus thân ngắn', 'Móc phủ niken đen, thân ngắn và mắt bẻ nghiêng.', '/items/hook/octopus.webp', 1900),
  ('Lưỡi câu Kahle lòng rộng', 'Móc thép màu đồng với lòng rộng và đường cong lệch.', '/items/hook/kahle.webp', 2000),
  ('Lưỡi câu Sproat', 'Móc thép tôi đen có phần uốn dẹt và thân thẳng.', '/items/hook/sproat.webp', 1700),
  ('Lưỡi câu Limerick', 'Móc màu đồng với thân dài và khúc uốn góc đặc trưng.', '/items/hook/limerick.webp', 1800),
  ('Lưỡi câu biển O''Shaughnessy', 'Móc thép không gỉ thân dày, dáng dài dùng câu biển.', '/items/hook/oshaughnessy.webp', 2600),
  ('Lưỡi câu EWG lòng siêu rộng', 'Móc thép đen có thân gấp bậc và lòng rộng cho mồi mềm.', '/items/hook/ewg-worm.webp', 2400),
  ('Lưỡi câu mồi mềm thân gấp', 'Móc phủ niken đen có thân gấp bậc và lòng hẹp.', '/items/hook/offset-worm.webp', 2100),
  ('Lưỡi câu Drop Shot', 'Móc thép mảnh thân ngắn, mắt thẳng để lắp bộ thẻo drop shot.', '/items/hook/drop-shot.webp', 2300),
  ('Lưỡi câu chống vướng', 'Móc đơn có thanh chắn mềm bảo vệ đầu nhọn khi qua rong.', '/items/hook/weedless.webp', 2800),
  ('Lưỡi câu jig mắt vuông góc', 'Móc thép đen có mắt bẻ 90 độ, chưa gắn đầu chì.', '/items/hook/jig-90.webp', 2500),
  ('Lưỡi câu swimbait gắn chì', 'Móc lòng rộng có chì ở bụng và lò xo giữ mồi tại mắt.', '/items/hook/weighted-swimbait.webp', 3600),
  ('Lưỡi câu chép thân cong', 'Móc thép phủ đen có thân cong, mắt cụp và mũi thẳng.', '/items/hook/carp-curved.webp', 2400),
  ('Lưỡi câu Chod mắt ngửa', 'Móc thép cứng thân ngắn, mắt ngửa cho bộ thẻo chod.', '/items/hook/chod.webp', 2700),
  ('Lưỡi câu fly khô không ngạnh', 'Móc thép mảnh màu đồng, không ngạnh, dùng buộc fly khô.', '/items/hook/barbless-dry-fly.webp', 1800),
  ('Lưỡi câu nymph thân cong', 'Móc thép màu đồng có thân cong sâu, dùng buộc nymph.', '/items/hook/nymph.webp', 2000),
  ('Lưỡi câu đôi salmon', 'Móc đôi bằng thép đen có hai mũi và một mắt chung.', '/items/hook/double-salmon.webp', 3200),
  ('Lưỡi câu assist jig đơn', 'Móc thép chắc nối dây assist bện đỏ, dùng với mồi jig.', '/items/hook/assist-jig.webp', 3800)
)
INSERT INTO public.items(category,name,information,image,"isDisabled",icon,quantity,price,classification,rpc,data,storage_type,updated_at)
SELECT 'hook',h.name,h.information,h.image,false,'🪝',1,h.price,'fishing',NULL,
 '{"catch_rate":1}'::jsonb,'unique',now()
FROM hooks h
WHERE NOT EXISTS (SELECT 1 FROM public.items i WHERE i.image=h.image OR i.name=h.name);
DO $$
BEGIN
 IF (SELECT count(*) FROM public.items WHERE image IN ('/items/hook/aberdeen.webp','/items/hook/baitholder.webp','/items/hook/siwash.webp','/items/hook/octopus.webp','/items/hook/kahle.webp','/items/hook/sproat.webp','/items/hook/limerick.webp','/items/hook/oshaughnessy.webp','/items/hook/ewg-worm.webp','/items/hook/offset-worm.webp','/items/hook/drop-shot.webp','/items/hook/weedless.webp','/items/hook/jig-90.webp','/items/hook/weighted-swimbait.webp','/items/hook/carp-curved.webp','/items/hook/chod.webp','/items/hook/barbless-dry-fly.webp','/items/hook/nymph.webp','/items/hook/double-salmon.webp','/items/hook/assist-jig.webp')) <> 20 THEN
  RAISE EXCEPTION 'Expected exactly 20 generated hook records';
 END IF;
END $$;
COMMIT;
