-- Reward catalog; verified project qxgiisntmkiehpptjsud.
-- Disabled catalog entries: reward opening is not supported by use_inventory_item.
BEGIN;
LOCK TABLE public.items IN SHARE ROW EXCLUSIVE MODE;
WITH rewards(name,information,image,category,price) AS (
VALUES
  ('Hộp quà thắt nơ','Hộp quà thắt nơ, vật phẩm phần thưởng sưu tầm trong trò chơi.','/items/reward/ribbon-gift-box.webp','selection',25000),
  ('Hộp quà tròn','Hộp quà tròn, vật phẩm phần thưởng sưu tầm trong trò chơi.','/items/reward/round-gift-box.webp','selection',25000),
  ('Hộp quà lục giác','Hộp quà lục giác, vật phẩm phần thưởng sưu tầm trong trò chơi.','/items/reward/hexagonal-gift-box.webp','selection',30000),
  ('Giỏ quà đan','Giỏ quà đan, vật phẩm phần thưởng sưu tầm trong trò chơi.','/items/reward/wicker-gift-basket.webp','selection',20000),
  ('Túi thưởng nhung','Túi thưởng nhung, vật phẩm phần thưởng sưu tầm trong trò chơi.','/items/reward/velvet-reward-pouch.webp','selection',15000),
  ('Túi thưởng da','Túi thưởng da, vật phẩm phần thưởng sưu tầm trong trò chơi.','/items/reward/leather-coin-purse.webp','selection',18000),
  ('Hộp thưởng khảm trai','Hộp thưởng khảm trai, vật phẩm phần thưởng sưu tầm trong trò chơi.','/items/reward/pearl-casket.webp','selection',40000),
  ('Ống thưởng tre','Ống thưởng tre, vật phẩm phần thưởng sưu tầm trong trò chơi.','/items/reward/bamboo-reward-tube.webp','selection',15000),
  ('Thùng thưởng niêm phong','Thùng thưởng niêm phong, vật phẩm phần thưởng sưu tầm trong trò chơi.','/items/reward/sealed-reward-crate.webp','selection',20000),
  ('Vali thưởng kim loại','Vali thưởng kim loại, vật phẩm phần thưởng sưu tầm trong trò chơi.','/items/reward/metal-reward-case.webp','selection',35000),
  ('Hộp thưởng sơn mài','Hộp thưởng sơn mài, vật phẩm phần thưởng sưu tầm trong trò chơi.','/items/reward/lacquer-reward-box.webp','selection',35000),
  ('Hộp thưởng vỏ sò','Hộp thưởng vỏ sò, vật phẩm phần thưởng sưu tầm trong trò chơi.','/items/reward/shell-reward-case.webp','selection',40000),
  ('Cúp cá vàng','Cúp cá vàng, vật phẩm phần thưởng sưu tầm trong trò chơi.','/items/reward/gold-fish-trophy.webp','trophy',100000),
  ('Cúp bạc hai quai','Cúp bạc hai quai, vật phẩm phần thưởng sưu tầm trong trò chơi.','/items/reward/silver-cup-trophy.webp','trophy',75000),
  ('Cúp người câu cá đồng','Cúp người câu cá đồng, vật phẩm phần thưởng sưu tầm trong trò chơi.','/items/reward/bronze-angler-trophy.webp','trophy',50000),
  ('Cúp pha lê sóng biển','Cúp pha lê sóng biển, vật phẩm phần thưởng sưu tầm trong trò chơi.','/items/reward/crystal-wave-trophy.webp','trophy',90000),
  ('Huy chương cá vàng','Huy chương cá vàng, vật phẩm phần thưởng sưu tầm trong trò chơi.','/items/reward/gold-fish-medal.webp','medal',30000),
  ('Huy chương neo bạc','Huy chương neo bạc, vật phẩm phần thưởng sưu tầm trong trò chơi.','/items/reward/silver-anchor-medal.webp','medal',22000),
  ('Huy chương sóng đồng','Huy chương sóng đồng, vật phẩm phần thưởng sưu tầm trong trò chơi.','/items/reward/bronze-wave-medal.webp','medal',15000),
  ('Huy hiệu cần thủ','Huy hiệu cần thủ, vật phẩm phần thưởng sưu tầm trong trò chơi.','/items/reward/enamel-angler-badge.webp','medal',12000)
)
INSERT INTO public.items(category,name,information,image,updated_at,"isDisabled",icon,quantity,price,classification,rpc,data,storage_type)
SELECT r.category,r.name,r.information,r.image,now(),true,'🎁',1,r.price,'reward',NULL,NULL,'unique'
FROM rewards r
WHERE NOT EXISTS (SELECT 1 FROM public.items i WHERE i.image=r.image OR i.name=r.name);
DO $$
BEGIN
  IF (SELECT count(*) FROM public.items WHERE image IN ('/items/reward/ribbon-gift-box.webp','/items/reward/round-gift-box.webp','/items/reward/hexagonal-gift-box.webp','/items/reward/wicker-gift-basket.webp','/items/reward/velvet-reward-pouch.webp','/items/reward/leather-coin-purse.webp','/items/reward/pearl-casket.webp','/items/reward/bamboo-reward-tube.webp','/items/reward/sealed-reward-crate.webp','/items/reward/metal-reward-case.webp','/items/reward/lacquer-reward-box.webp','/items/reward/shell-reward-case.webp','/items/reward/gold-fish-trophy.webp','/items/reward/silver-cup-trophy.webp','/items/reward/bronze-angler-trophy.webp','/items/reward/crystal-wave-trophy.webp','/items/reward/gold-fish-medal.webp','/items/reward/silver-anchor-medal.webp','/items/reward/bronze-wave-medal.webp','/items/reward/enamel-angler-badge.webp')) <> 20 THEN
    RAISE EXCEPTION 'Expected 20 generated reward records';
  END IF;
END $$;
COMMIT;
