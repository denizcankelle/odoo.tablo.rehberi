-- Stok durumu: depo ve konum bazında eldeki, rezerve ve kullanılabilir miktar
-- Yalnızca depo içi konumlar alınır. Miktarlar ürünün ana ölçü birimindedir.
-- Değer, güncel birim maliyetle yaklaşık hesaptır; FIFO kullanan ürünlerde muhasebe değerinden farklı olabilir.
-- Konsinye mallar (sahibi dolu olan satırlar) miktarda görünür, değere katılmaz.
WITH p AS (
    SELECT 1 AS sirket
)
SELECT w.name AS depo, k.complete_name AS konum,
       u.default_code AS stok_kodu, COALESCE(t.name ->> 'tr_TR', t.name ->> 'en_US') AS urun,
       COALESCE(b.name ->> 'tr_TR', b.name ->> 'en_US') AS birim,
       SUM(q.quantity) AS eldeki, SUM(q.reserved_quantity) AS rezerve,
       SUM(q.quantity - q.reserved_quantity) AS kullanilabilir,
       ROUND(SUM(CASE WHEN q.owner_id IS NULL THEN q.quantity ELSE 0 END
                 * COALESCE(CAST(u.standard_price ->> CAST(p.sirket AS varchar) AS numeric), 0)), 2) AS deger
FROM p
JOIN stock_quant q ON q.company_id = p.sirket
JOIN stock_location k ON k.id = q.location_id AND k.usage = 'internal'
LEFT JOIN stock_warehouse w ON w.id = k.warehouse_id
JOIN product_product u ON u.id = q.product_id
JOIN product_template t ON t.id = u.product_tmpl_id
JOIN uom_uom b ON b.id = t.uom_id
GROUP BY w.name, k.complete_name, u.id, u.default_code, t.name, b.name
HAVING SUM(q.quantity) <> 0
ORDER BY depo, konum, stok_kodu;
