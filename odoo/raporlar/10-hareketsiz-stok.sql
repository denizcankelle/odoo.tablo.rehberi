-- Hareketsiz stok: elde olup seçilen gün sayısından uzun süredir çıkışı olmayan ürünler
-- Çıkış: depo içinden müşteriye, üretime veya tedarikçiye giden, gerçekleşmiş hareket. Transferler ve sayım farkları çıkış sayılmaz.
-- Son girişi de bu süreden yeni olan ürünler listelenmez.
WITH p AS (
    SELECT 1 AS sirket, 180 AS gun, CURRENT_DATE AS tarih
), stok AS (
    SELECT q.product_id, SUM(q.quantity) AS eldeki
    FROM p
    JOIN stock_quant q ON q.company_id = p.sirket
    JOIN stock_location k ON k.id = q.location_id AND k.usage = 'internal'
    GROUP BY q.product_id
    HAVING SUM(q.quantity) > 0
), hareket AS (
    SELECT m.product_id,
           MAX(CASE WHEN c.usage = 'internal' AND g.usage IN ('customer', 'production', 'supplier') THEN m.date END) AS son_cikis,
           MAX(CASE WHEN g.usage = 'internal' AND c.usage NOT IN ('internal', 'transit') THEN m.date END) AS son_giris
    FROM p
    JOIN stock_move m ON m.company_id = p.sirket AND m.state = 'done'
    JOIN stock_location c ON c.id = m.location_id
    JOIN stock_location g ON g.id = m.location_dest_id
    GROUP BY m.product_id
)
SELECT u.default_code AS stok_kodu, COALESCE(t.name ->> 'tr_TR', t.name ->> 'en_US') AS urun,
       s.eldeki, CAST(h.son_giris AS date) AS son_giris, CAST(h.son_cikis AS date) AS son_cikis,
       p.tarih - CAST(COALESCE(h.son_cikis, h.son_giris) AS date) AS hareketsiz_gun
FROM stok s
CROSS JOIN p
JOIN product_product u ON u.id = s.product_id
JOIN product_template t ON t.id = u.product_tmpl_id
LEFT JOIN hareket h ON h.product_id = s.product_id
WHERE COALESCE(CAST(h.son_cikis AS date), DATE '1900-01-01') < p.tarih - p.gun
  AND COALESCE(CAST(h.son_giris AS date), DATE '1900-01-01') < p.tarih - p.gun
ORDER BY hareketsiz_gun DESC NULLS FIRST, stok_kodu;
