-- Son kullanma tarihi geçmiş veya yaklaşan stoklar (lot bazında)
-- Ürünlerde son kullanma tarihi izleniyorsa çalışır (product_expiry modülü).
-- Miktar ürünün ana ölçü birimindedir. gun, kaç gün sonrasına kadar bakılacağını belirler.
WITH p AS (
    SELECT 1 AS sirket, 60 AS gun, CURRENT_DATE AS tarih
), lot AS (
    SELECT id, name, product_id, CAST(expiration_date AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date) AS skt
    FROM stock_lot
    WHERE expiration_date IS NOT NULL
)
SELECT u.default_code AS stok_kodu, COALESCE(t.name ->> 'tr_TR', t.name ->> 'en_US') AS urun,
       l.name AS lot_no, k.complete_name AS konum, SUM(q.quantity) AS miktar,
       l.skt AS son_kullanma, l.skt - p.tarih AS kalan_gun,
       CASE WHEN l.skt < p.tarih THEN 'Geçti' ELSE 'Yaklaşıyor' END AS durum
FROM p
JOIN stock_quant q ON q.company_id = p.sirket
JOIN stock_location k ON k.id = q.location_id AND k.usage = 'internal'
JOIN lot l ON l.id = q.lot_id AND l.skt <= p.tarih + p.gun
JOIN product_product u ON u.id = q.product_id
JOIN product_template t ON t.id = u.product_tmpl_id
GROUP BY u.default_code, t.name, l.name, k.complete_name, l.skt, p.tarih
HAVING SUM(q.quantity) > 0
ORDER BY l.skt, stok_kodu, lot_no;
