-- Generated line catalog; verified project qxgiisntmkiehpptjsud.
-- Preserve existing line balance: durability=110, unique storage, quantity=1.
-- Idempotent by image or name.
BEGIN;
LOCK TABLE public.items IN SHARE ROW EXCLUSIVE MODE;
WITH lines(name,information,image,price) AS (
VALUES
  ('Dây copolymer câu máy', 'Dây đơn copolymer màu hổ phách nhạt, cuốn trên ống nhựa thấp.', '/items/line/copolymer.webp', 9000),
  ('Dây bện PE lõi rỗng', 'Dây bện PE màu xanh lam, cấu trúc lõi rỗng dùng cho bộ dây câu biển.', '/items/line/hollow-braid.webp', 26000),
  ('Dây PE ép nhiệt', 'Dây PE ép nhiệt màu khói, có bề mặt liền và tiết diện mảnh.', '/items/line/fused-superline.webp', 21000),
  ('Dây câu lõi chì phân màu', 'Dây trolling có lõi chì và lớp bện ngoài chia đoạn màu.', '/items/line/lead-core.webp', 28000),
  ('Dây backing Dacron', 'Dây bện polyester Dacron màu cam, dùng làm dây backing cho máy fly.', '/items/line/dacron-backing.webp', 14000),
  ('Dây leader thép 7 sợi', 'Dây leader thép không gỉ bện 7 sợi màu bạc, cuộn trên ống nhỏ.', '/items/line/steel-7-strand.webp', 13000),
  ('Dây leader thép 49 sợi', 'Dây cáp thép bện mềm 49 sợi phủ màu nâu sẫm.', '/items/line/steel-49-strand.webp', 18000),
  ('Dây leader titanium đơn', 'Dây leader titanium đơn màu xám, dạng sợi kim loại liền.', '/items/line/titanium-single.webp', 25000),
  ('Dây leader titanium bện', 'Dây leader titanium bện mềm màu xám đen, dùng làm đoạn dây ngọn.', '/items/line/titanium-knotable.webp', 31000),
  ('Dây leader sợi aramid', 'Dây leader bện sợi aramid màu vàng tự nhiên, không có lớp kim loại.', '/items/line/kevlar-leader.webp', 17000),
  ('Dây fly nổi đầu nặng WF', 'Dây fly nổi dạng WF màu xanh ngọc, có phần đầu dày hơn phần dây chạy.', '/items/line/fly-wf-floating.webp', 24000),
  ('Dây fly nổi hai đầu côn DT', 'Dây fly nổi dạng DT màu kem, có cấu trúc thuôn ở cả hai đầu.', '/items/line/fly-dt-floating.webp', 23000),
  ('Dây fly chìm toàn phần', 'Dây fly chìm màu than chì, lớp phủ sẫm và tiết diện tròn.', '/items/line/fly-full-sinking.webp', 27000),
  ('Dây fly chìm chậm', 'Dây fly intermediate màu xanh lam nhạt bán trong suốt.', '/items/line/fly-intermediate.webp', 26000),
  ('Dây fly đầu chìm', 'Dây fly hai màu với thân nổi màu vàng và đoạn đầu chìm màu đen.', '/items/line/fly-sink-tip.webp', 29000),
  ('Dây fly đầu phóng', 'Đoạn dây fly shooting head màu đỏ san hô, thân ngắn và dày.', '/items/line/shooting-head.webp', 22000),
  ('Dây chạy fly shooting line', 'Dây running line màu vàng chanh, tiết diện nhỏ và đều.', '/items/line/fly-running.webp', 16000),
  ('Dây Tenkara level', 'Dây Tenkara level màu cam huỳnh quang, cuốn trên vòng giữ dây có rãnh.', '/items/line/tenkara-level.webp', 15000),
  ('Dây Tenkara bện côn', 'Dây Tenkara bện côn màu nâu vàng, có vòng nối nhỏ ở đầu.', '/items/line/tenkara-furled.webp', 19000),
  ('Dây thẻo bện phủ câu chép', 'Dây thẻo bện phủ màu xanh rêu, phần đầu lộ lõi bện mềm.', '/items/line/carp-coated-braid.webp', 20000)
)
INSERT INTO public.items(category,name,information,image,"isDisabled",icon,quantity,price,classification,rpc,data,storage_type,updated_at)
SELECT 'line',l.name,l.information,l.image,false,'🧵',1,l.price,'fishing',NULL,
 '{"durability":110}'::jsonb,'unique',now()
FROM lines l
WHERE NOT EXISTS (SELECT 1 FROM public.items i WHERE i.image=l.image OR i.name=l.name);
DO $$
BEGIN
 IF (SELECT count(*) FROM public.items WHERE image IN ('/items/line/copolymer.webp','/items/line/hollow-braid.webp','/items/line/fused-superline.webp','/items/line/lead-core.webp','/items/line/dacron-backing.webp','/items/line/steel-7-strand.webp','/items/line/steel-49-strand.webp','/items/line/titanium-single.webp','/items/line/titanium-knotable.webp','/items/line/kevlar-leader.webp','/items/line/fly-wf-floating.webp','/items/line/fly-dt-floating.webp','/items/line/fly-full-sinking.webp','/items/line/fly-intermediate.webp','/items/line/fly-sink-tip.webp','/items/line/shooting-head.webp','/items/line/fly-running.webp','/items/line/tenkara-level.webp','/items/line/tenkara-furled.webp','/items/line/carp-coated-braid.webp')) <> 20 THEN
  RAISE EXCEPTION 'Expected exactly 20 generated line records';
 END IF;
END $$;
COMMIT;
