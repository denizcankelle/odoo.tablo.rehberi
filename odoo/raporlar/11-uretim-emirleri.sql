-- Açık üretim emirleri, tamamlanan miktar ve gecikme
-- Tamamlanan miktar, üretim emrinin ürününü giren gerçekleşmiş stok hareketlerinden toplanır (yan ürünler hariç).
WITH p AS (
    SELECT 1 AS sirket, CURRENT_DATE AS tarih
), giren AS (
    SELECT o.id, SUM(m.quantity_product_uom) AS miktar
    FROM mrp_production o
    JOIN stock_move m ON m.production_id = o.id AND m.product_id = o.product_id AND m.state = 'done'
    GROUP BY o.id
)
SELECT o.name AS emir_no, u.default_code AS stok_kodu,
       COALESCE(t.name ->> 'tr_TR', t.name ->> 'en_US') AS urun,
       o.state AS durum, o.product_uom_qty AS planlanan, COALESCE(g.miktar, 0) AS tamamlanan,
       CAST(o.date_start AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date) AS baslangic,
       CAST(o.date_deadline AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date) AS son_tarih,
       CASE WHEN CAST(o.date_deadline AS date) < p.tarih THEN 'Gecikti' ELSE '' END AS gecikme
FROM p
JOIN mrp_production o ON o.company_id = p.sirket AND o.state IN ('confirmed', 'progress', 'to_close')
JOIN product_product u ON u.id = o.product_id
JOIN product_template t ON t.id = u.product_tmpl_id
LEFT JOIN giren g ON g.id = o.id
ORDER BY o.date_deadline NULLS LAST, o.name;
