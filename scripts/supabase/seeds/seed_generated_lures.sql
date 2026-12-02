-- Lure catalog; verified project qxgiisntmkiehpptjsud.
-- Preserve existing lure state: disabled, no gameplay data.
BEGIN;
LOCK TABLE public.items IN SHARE ROW EXCLUSIVE MODE;
WITH lures(name,information,image,price) AS (
VALUES
  ('Mồi popper miệng lõm 7cm','Mồi nổi thân ngắn màu đỏ trắng, có miệng lõm và hai móc ba.','/items/lure/popper-cupped.webp',9500),
  ('Mồi pencil đi zíc zắc 11cm','Mồi pencil thân thuôn màu xanh bạc, không có lưỡi nhựa phía trước.','/items/lure/walking-pencil.webp',11000),
  ('Mồi cánh quạt hai đầu 8cm','Mồi nổi màu vàng đen, có cánh quạt kim loại ở đầu và đuôi.','/items/lure/twin-prop.webp',10500),
  ('Mồi crawler cánh kim loại 6cm','Mồi crawler thân bầu màu đen tím, có hai cánh kim loại dang ngang.','/items/lure/crawler-wings.webp',12000),
  ('Mồi buzzbait cánh quạt 14g','Mồi buzzbait khung dây chữ V, có cánh quạt nhôm và tua silicone trắng.','/items/lure/buzzbait.webp',10000),
  ('Mồi spinnerbait hai lá 18g','Mồi spinnerbait khung chữ V, có hai lá kim loại và tua vàng xanh.','/items/lure/spinnerbait-tandem.webp',12500),
  ('Mồi rung lá lục giác 12g','Mồi thân tua màu nâu xanh, có lá kim loại lục giác gắn trước đầu chì.','/items/lure/bladed-jig.webp',11500),
  ('Mồi spinner trục thẳng 7g','Mồi spinner trục thẳng bằng đồng, có lá xoay bầu dục và đuôi lông đỏ.','/items/lure/inline-spinner.webp',6500),
  ('Mồi cá rung không lưỡi 6cm','Mồi cá thân dẹt màu cam sọc đen, có khoen nối trên lưng và hai móc ba.','/items/lure/lipless-crank.webp',8500),
  ('Mồi crank lặn sâu 5cm','Mồi crank thân tròn xanh vàng, có lưỡi nhựa trong dài và hai móc ba.','/items/lure/deep-diving-crank.webp',10000),
  ('Mồi jerkbait lơ lửng 12cm','Mồi jerkbait thân dài màu bạc hồng, có lưỡi ngắn và ba móc ba.','/items/lure/suspending-jerkbait.webp',13500),
  ('Mồi cá nhiều khớp 15cm','Mồi cá bằng nhựa cứng gồm sáu đốt, có màu xanh lục và vây đuôi mềm.','/items/lure/jointed-swimbait.webp',18000),
  ('Mồi glide hai đốt 18cm','Mồi glide thân dày màu bạc xám, gồm hai đốt lớn nối bằng khớp.','/items/lure/glidebait.webp',22000),
  ('Mồi cá mềm đuôi mái chèo 10cm','Mồi cá silicone xanh trong ánh nhũ, có đuôi mái chèo lớn, chưa gắn móc.','/items/lure/soft-paddle-tail.webp',7500),
  ('Mồi grub đuôi xoắn 5cm','Mồi grub silicone màu vàng cam, có thân đốt ngắn và đuôi cong hình lưỡi liềm.','/items/lure/curly-tail-grub.webp',4500),
  ('Mồi tôm càng mềm 8cm','Mồi tôm càng silicone màu nâu đỏ, có hai càng lớn và nhiều chân nhỏ.','/items/lure/soft-crawfish.webp',7000),
  ('Mồi tôm mềm 7cm','Mồi tôm silicone trong màu hồng, có thân đốt, râu và quạt đuôi.','/items/lure/soft-shrimp.webp',6500),
  ('Mồi mực tua trolling 13cm','Mồi mực trolling màu tím hồng, có đầu resin và chùm tua dài.','/items/lure/squid-skirt.webp',14000),
  ('Mồi blade kim loại 10g','Mồi blade kim loại thân dẹt màu xanh bạc, có ba lỗ chỉnh trên lưng.','/items/lure/metal-blade.webp',6000),
  ('Mồi chuột nổi 6cm','Mồi chuột nổi màu xám nâu, có tai tròn, đuôi mềm và móc kép ôm lưng.','/items/lure/mouse-topwater.webp',10500)
)
INSERT INTO public.items(category,name,information,image,"isDisabled",icon,quantity,price,classification,rpc,data,storage_type,updated_at)
SELECT 'lure',l.name,l.information,l.image,true,'🐟',1,l.price,'fishing',NULL,NULL,'unique',now()
FROM lures l
WHERE NOT EXISTS (SELECT 1 FROM public.items i WHERE i.image=l.image OR i.name=l.name);
DO $$
BEGIN
  IF (SELECT count(*) FROM public.items WHERE category='lure' AND image IN ('/items/lure/popper-cupped.webp','/items/lure/walking-pencil.webp','/items/lure/twin-prop.webp','/items/lure/crawler-wings.webp','/items/lure/buzzbait.webp','/items/lure/spinnerbait-tandem.webp','/items/lure/bladed-jig.webp','/items/lure/inline-spinner.webp','/items/lure/lipless-crank.webp','/items/lure/deep-diving-crank.webp','/items/lure/suspending-jerkbait.webp','/items/lure/jointed-swimbait.webp','/items/lure/glidebait.webp','/items/lure/soft-paddle-tail.webp','/items/lure/curly-tail-grub.webp','/items/lure/soft-crawfish.webp','/items/lure/soft-shrimp.webp','/items/lure/squid-skirt.webp','/items/lure/metal-blade.webp','/items/lure/mouse-topwater.webp')) <> 20 THEN
    RAISE EXCEPTION 'Expected exactly 20 generated lures';
  END IF;
END $$;
COMMIT;
