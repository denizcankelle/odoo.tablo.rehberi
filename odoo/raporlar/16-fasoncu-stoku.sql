-- Fason üreticilerde bulunan malzeme
-- Fason konumu şirket kartında tanımlıdır (res_company.subcontracting_location_id, mrp_subcontracting modülü).
-- Fasonculara ayrı konum açıldıysa her biri ayrı satırda görünür; açılmadıysa hepsi ortak konumdadır.
WITH p AS (
    SELECT 1 AS sirket
)
SELECT k.complete_name AS fason_konumu, u.default_code AS stok_kodu,
       COALESCE(t.name ->> 'tr_TR', t.name ->> 'en_US') AS malzeme,
       SUM(q.quantity) AS miktar, COALESCE(b.name ->> 'tr_TR', b.name ->> 'en_US') AS birim
FROM p
JOIN res_company s ON s.id = p.sirket
JOIN stock_location ust ON ust.id = s.subcontracting_location_id
JOIN stock_location k ON k.parent_path LIKE ust.parent_path || '%'
JOIN stock_quant q ON q.location_id = k.id AND q.company_id = p.sirket
JOIN product_product u ON u.id = q.product_id
JOIN product_template t ON t.id = u.product_tmpl_id
JOIN uom_uom b ON b.id = t.uom_id
GROUP BY k.complete_name, u.id, u.default_code, t.name, b.name
HAVING SUM(q.quantity) <> 0
ORDER BY fason_konumu, stok_kodu;
