-- Stok devir hızı: dönem çıkışının ortalama stoka oranı ve stokta kalma günü
-- Ortalama stok = (dönem başı + dönem sonu) / 2. Miktar bazındadır. GUN, seçilen dönemin gün sayısıdır.
-- Gerçekleşen stok hareketlerinden. Çıkış: depodan müşteriye ve üretime giden eksi geri gelen. Miktar hareketin birimindedir; ana birimden farklı birim kullanıyorsanız çevirin.
WITH P AS (
    SELECT 1 AS SIRKET, DATE '2026-01-01' AS BAS, DATE '2026-12-31' AS BIT, 365 AS GUN
), HAREKET AS (
    SELECT m.product_id, CAST(m.date AS date) AS TARIH, m.quantity,
           CASE WHEN g.usage = 'internal' THEN 1 ELSE 0 END - CASE WHEN c.usage = 'internal' THEN 1 ELSE 0 END AS YON,
           CASE WHEN c.usage IN ('customer', 'production') OR g.usage IN ('customer', 'production') THEN 1 ELSE 0 END AS DEVIRE_GIRER
    FROM P
    JOIN stock_move m ON m.company_id = P.SIRKET AND m.state = 'done' AND m.date < P.BIT + 1
    JOIN stock_location c ON c.id = m.location_id
    JOIN stock_location g ON g.id = m.location_dest_id
), STOK_OZET AS (
    SELECT h.product_id AS STOK,
           SUM(CASE WHEN h.TARIH < P.BAS THEN h.YON * h.quantity ELSE 0 END) AS DONEM_BASI,
           SUM(h.YON * h.quantity) AS DONEM_SONU,
           SUM(CASE WHEN h.TARIH >= P.BAS THEN -h.YON * h.DEVIRE_GIRER * h.quantity ELSE 0 END) AS CIKIS
    FROM HAREKET h
    CROSS JOIN P
    GROUP BY h.product_id
)
SELECT u.default_code AS STOK_KODU, COALESCE(t.name ->> 'tr_TR', t.name ->> 'en_US') AS STOK_ADI,
       k.DONEM_BASI AS DONEM_BASI, k.DONEM_SONU AS DONEM_SONU, k.CIKIS AS CIKIS,
       ROUND(k.CIKIS / NULLIF((k.DONEM_BASI + k.DONEM_SONU) / 2.0, 0), 2) AS DEVIR_HIZI,
       ROUND(P.GUN * (k.DONEM_BASI + k.DONEM_SONU) / 2.0 / NULLIF(k.CIKIS, 0), 0) AS STOKTA_KALMA_GUNU
FROM STOK_OZET k
CROSS JOIN P
JOIN product_product u ON u.id = k.STOK
JOIN product_template t ON t.id = u.product_tmpl_id
WHERE k.CIKIS <> 0 OR k.DONEM_BASI <> 0 OR k.DONEM_SONU <> 0
ORDER BY DEVIR_HIZI DESC NULLS LAST, STOK_KODU;
