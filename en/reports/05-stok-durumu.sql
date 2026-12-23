-- Stock status: on hand, reserved and available quantity by warehouse and location
-- Only internal locations are included. Quantities are in the product's base unit of measure.
-- The value is an estimate at the current unit cost; for products using FIFO it can differ from the accounting value.
-- Consignment goods (rows with an owner) appear in the quantity but are not included in the value.
-- Names are in Turkish (tr_TR) if available, otherwise in English; change the language code if needed.
WITH p AS (
    SELECT 1 AS company
)
SELECT w.name AS warehouse, k.complete_name AS location,
       u.default_code AS product_code, COALESCE(t.name ->> 'tr_TR', t.name ->> 'en_US') AS product,
       COALESCE(b.name ->> 'tr_TR', b.name ->> 'en_US') AS unit,
       SUM(q.quantity) AS on_hand, SUM(q.reserved_quantity) AS reserved,
       SUM(q.quantity - q.reserved_quantity) AS available,
       ROUND(SUM(CASE WHEN q.owner_id IS NULL THEN q.quantity ELSE 0 END
                 * COALESCE(CAST(u.standard_price ->> CAST(p.company AS varchar) AS numeric), 0)), 2) AS value
FROM p
JOIN stock_quant q ON q.company_id = p.company
JOIN stock_location k ON k.id = q.location_id AND k.usage = 'internal'
LEFT JOIN stock_warehouse w ON w.id = k.warehouse_id
JOIN product_product u ON u.id = q.product_id
JOIN product_template t ON t.id = u.product_tmpl_id
JOIN uom_uom b ON b.id = t.uom_id
GROUP BY w.name, k.complete_name, u.id, u.default_code, t.name, b.name
HAVING SUM(q.quantity) <> 0
ORDER BY warehouse, location, product_code;
