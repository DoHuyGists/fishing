-- Additional line catalog, batch 02; verified project qxgiisntmkiehpptjsud.
-- Keep durability=110, unique storage, quantity=1. Idempotent by image or name.
BEGIN;
LOCK TABLE public.items IN SHARE ROW EXCLUSIVE MODE;
WITH lines(name,information,image,price) AS (
VALUES
  ('Dây fly lụa tự nhiên','Dây fly bện từ sợi lụa màu mật ong, có bề mặt sợi mịn.','/items/line/silk-fly.webp',32000),
  ('Dây câu bện lông đuôi ngựa','Dây câu truyền thống bện từ lông đuôi ngựa, màu nâu xen trắng ngà.','/items/line/horsehair-furled.webp',23000),
  ('Dây trolling đồng bện','Dây trolling đồng bện màu đỏ đồng, cuốn trên ống sâu.','/items/line/copper-trolling.webp',30000),
  ('Dây trolling hợp kim Monel','Dây trolling bằng hợp kim nickel–đồng màu bạc xám.','/items/line/monel-trolling.webp',34000),
  ('Dây trolling thép không gỉ','Dây trolling thép không gỉ màu bạc, dạng sợi đơn cuốn trên ống lớn.','/items/line/stainless-trolling.webp',27000),
  ('Dây PE bện 4 sợi','Dây PE bện 4 sợi màu xanh lá sẫm, có vân bện rõ.','/items/line/pe-4-carrier.webp',15000),
  ('Dây PE bện 8 sợi','Dây PE bện 8 sợi màu tím, tiết diện tròn và vân bện mịn.','/items/line/pe-8-carrier.webp',22000),
  ('Dây PE bện 12 sợi phân màu','Dây PE bện 12 sợi chia đoạn màu xanh lam, hồng và trắng.','/items/line/pe-12-carrier.webp',29000),
  ('Dây nylon phủ fluorocarbon','Dây nylon phủ fluorocarbon màu xanh khói nhạt, cuốn trên ống trong.','/items/line/fluoro-coated-nylon.webp',11000),
  ('Dây shock leader mono cứng','Dây shock leader monofilament cứng màu hổ phách, có tiết diện dày.','/items/line/hard-mono-shock.webp',14000),
  ('Dây shock leader côn câu bờ','Dây shock leader màu hồng nhạt, thuôn từ đoạn gốc dày tới đoạn nối mảnh.','/items/line/tapered-surf-shock.webp',17000),
  ('Dây leader côn nylon câu fly','Dây leader nylon trong màu ngà, có gốc dày và ngọn mảnh.','/items/line/tapered-fly-leader.webp',12000),
  ('Dây tippet fluorocarbon siêu mảnh','Dây tippet fluorocarbon trong suốt dùng nối ngọn bộ dây fly.','/items/line/fluoro-tippet.webp',16000),
  ('Dây báo tín hiệu Euro nymph','Dây báo tín hiệu câu nymph với các đoạn màu cam và vàng chanh xen kẽ.','/items/line/euro-sighter.webp',13000),
  ('Dây mono chuyên câu băng','Dây monofilament câu băng màu xanh băng nhạt, cuốn trên ống nhỏ.','/items/line/ice-mono.webp',10000),
  ('Dây thẻo bện mềm không phủ','Dây thẻo câu chép bện mềm màu nâu sẫm, không có lớp phủ ngoài.','/items/line/carp-uncoated-braid.webp',14000),
  ('Dây leader lõi chì câu chép','Dây leader câu chép có vỏ bện rằn ri và lõi chì, hai đầu tạo vòng nối.','/items/line/carp-leadcore-leader.webp',21000),
  ('Dây leader chìm không chì','Dây leader bện chìm màu xám nâu, thân dày và hai đầu có vòng nối.','/items/line/leadfree-heavy-leader.webp',24000),
  ('Dây leader cáp thép phủ nylon','Dây cáp thép nhiều sợi phủ nylon màu xanh trong, cuốn trên ống hẹp.','/items/line/nylon-coated-wire.webp',15000),
  ('Dây chạy mono tiết diện dẹt','Dây chạy monofilament màu cam san hô, tiết diện dẹt dùng cho bộ fly.','/items/line/flat-mono-shooting.webp',18000)
)
INSERT INTO public.items(category,name,information,image,"isDisabled",icon,quantity,price,classification,rpc,data,storage_type,updated_at)
SELECT 'line',l.name,l.information,l.image,false,'🧵',1,l.price,'fishing',NULL,
 '{"durability":110}'::jsonb,'unique',now()
FROM lines l
WHERE NOT EXISTS (SELECT 1 FROM public.items i WHERE i.image=l.image OR i.name=l.name);
DO $$
BEGIN
 IF (SELECT count(*) FROM public.items WHERE image IN ('/items/line/silk-fly.webp','/items/line/horsehair-furled.webp','/items/line/copper-trolling.webp','/items/line/monel-trolling.webp','/items/line/stainless-trolling.webp','/items/line/pe-4-carrier.webp','/items/line/pe-8-carrier.webp','/items/line/pe-12-carrier.webp','/items/line/fluoro-coated-nylon.webp','/items/line/hard-mono-shock.webp','/items/line/tapered-surf-shock.webp','/items/line/tapered-fly-leader.webp','/items/line/fluoro-tippet.webp','/items/line/euro-sighter.webp','/items/line/ice-mono.webp','/items/line/carp-uncoated-braid.webp','/items/line/carp-leadcore-leader.webp','/items/line/leadfree-heavy-leader.webp','/items/line/nylon-coated-wire.webp','/items/line/flat-mono-shooting.webp')) <> 20 THEN
  RAISE EXCEPTION 'Expected exactly 20 generated line records for batch 02';
 END IF;
END $$;
COMMIT;
