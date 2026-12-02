-- Reel catalog; verified project qxgiisntmkiehpptjsud.
-- Preserve current reel balance: pull_strength=20.
BEGIN;
LOCK TABLE public.items IN SHARE ROW EXCLUSIVE MODE;
WITH reels(name,information,image,price) AS (
VALUES
  ('Máy spincast nút bấm','Máy spincast vỏ kín màu đỏ bạc, có nút bấm phía sau và tay quay đơn.','/items/reel/spincast-pushbutton.webp',14000),
  ('Máy underspin cò bóp','Máy underspin vỏ kín màu xanh bạc, có cò bóp dưới chân gá.','/items/reel/underspin-trigger.webp',16000),
  ('Máy ngang BFS siêu nhẹ','Máy ngang BFS thân thấp màu đen tím, có ống dây nông và tay quay kép.','/items/reel/baitcast-bfs.webp',32000),
  ('Máy ngang tròn cổ điển','Máy ngang thân tròn bằng nhôm màu vàng đồng, có bộ rải dây và tay quay kép.','/items/reel/round-baitcast.webp',28000),
  ('Máy ngang tay phải tải nặng','Máy ngang tay phải thân rộng màu đen đỏ, có ống dây sâu và tay quay lực.','/items/reel/baitcast-power.webp',39000),
  ('Máy fly chốt lẫy','Máy fly chốt lẫy bằng nhôm bạc, có khung tròn đục lỗ và tay quay nhỏ.','/items/reel/fly-click-pawl.webp',21000),
  ('Máy fly trục lớn','Máy fly nhôm xanh ngọc với trục lớn, nan mở và núm hãm đĩa phía sau.','/items/reel/fly-large-arbor.webp',34000),
  ('Máy fly biển kín nước','Máy fly biển màu titan xanh, có khung sâu và cụm hãm kín.','/items/reel/fly-saltwater.webp',47000),
  ('Máy centerpin câu phao','Máy centerpin màu bạc đen, có ống dây tròn lớn và hai núm quay đối xứng.','/items/reel/centerpin-float.webp',26000),
  ('Máy mooching cá hồi','Máy mooching màu nâu đồng, có ống dây lớn và hai tay nắm ngắn.','/items/reel/mooching.webp',30000),
  ('Máy sidecast xoay ngang','Máy sidecast màu xanh rêu, có ống dây tròn gắn trên khớp xoay.','/items/reel/sidecast.webp',24000),
  ('Máy trolling hãm sao','Máy trolling màu đen bạc, có ống dây sâu và núm hãm hình sao cạnh tay quay.','/items/reel/trolling-star-drag.webp',36000),
  ('Máy trolling hãm cần gạt','Máy trolling màu vàng kim, có cần gạt hãm bên hông và tay quay lực lớn.','/items/reel/trolling-lever-drag.webp',49000),
  ('Máy trolling hai tốc độ','Máy trolling hai tốc độ màu bạc xanh, có nút chuyển số tại trục tay quay.','/items/reel/trolling-two-speed.webp',58000),
  ('Máy trolling đếm dây','Máy trolling màu đen xám, có cụm đếm dây cơ học phía trên và bộ rải dây.','/items/reel/trolling-line-counter.webp',43000),
  ('Máy điện câu sâu','Máy câu điện màu đen xanh, có cụm mô tơ, màn hình và tay quay phụ.','/items/reel/electric-deep-drop.webp',72000),
  ('Máy đứng surf 10000','Máy đứng câu bờ cỡ 10000 màu bạc cam, có ống dây côn dài và chân gá cao.','/items/reel/surf-longcast.webp',45000),
  ('Máy đứng baitrunner câu chép','Máy đứng câu chép màu xanh rêu đen, có cần nhả dây phụ phía sau.','/items/reel/carp-baitrunner.webp',37000),
  ('Máy inline câu băng','Máy inline câu băng màu cam đen, có ống dây tròn và cần nhả nhanh.','/items/reel/ice-inline.webp',22000),
  ('Máy đứng siêu nhẹ 500','Máy đứng cỡ 500 màu bạc hồng, có thân nhỏ, ống dây nông và tay nắm nút tròn.','/items/reel/spinning-ultralight.webp',19000)
)
INSERT INTO public.items(category,name,information,image,"isDisabled",icon,quantity,price,classification,rpc,data,storage_type,updated_at)
SELECT 'reel',r.name,r.information,r.image,false,'⚙️',1,r.price,'fishing',NULL,'{"pull_strength":20}'::jsonb,'unique',now()
FROM reels r
WHERE NOT EXISTS (SELECT 1 FROM public.items i WHERE i.image=r.image OR i.name=r.name);
DO $$
BEGIN
  IF (SELECT count(*) FROM public.items WHERE category='reel' AND image IN ('/items/reel/spincast-pushbutton.webp','/items/reel/underspin-trigger.webp','/items/reel/baitcast-bfs.webp','/items/reel/round-baitcast.webp','/items/reel/baitcast-power.webp','/items/reel/fly-click-pawl.webp','/items/reel/fly-large-arbor.webp','/items/reel/fly-saltwater.webp','/items/reel/centerpin-float.webp','/items/reel/mooching.webp','/items/reel/sidecast.webp','/items/reel/trolling-star-drag.webp','/items/reel/trolling-lever-drag.webp','/items/reel/trolling-two-speed.webp','/items/reel/trolling-line-counter.webp','/items/reel/electric-deep-drop.webp','/items/reel/surf-longcast.webp','/items/reel/carp-baitrunner.webp','/items/reel/ice-inline.webp','/items/reel/spinning-ultralight.webp')) <> 20 THEN
    RAISE EXCEPTION 'Expected exactly 20 generated reels';
  END IF;
END $$;
COMMIT;
