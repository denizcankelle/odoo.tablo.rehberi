-- Materials held by subcontractors
-- The subcontracting location is defined on the company (res_company.subcontracting_location_id, mrp_subcontracting module).
-- If subcontractors have their own locations, each appears in a separate row; otherwise they all share the common location.
-- Names are in Turkish (tr_TR) if available, otherwise in English; change the language code if needed.
WITH p AS (
    SELECT 1 AS company
)
SELECT k.complete_name AS subcontracting_location, u.default_code AS product_code,
       COALESCE(t.name ->> 'tr_TR', t.name ->> 'en_US') AS material,
       SUM(q.quantity) AS quantity, COALESCE(b.name ->> 'tr_TR', b.name ->> 'en_US') AS unit
FROM p
JOIN res_company s ON s.id = p.company
JOIN stock_location parent_location ON parent_location.id = s.subcontracting_location_id
JOIN stock_location k ON k.parent_path LIKE parent_location.parent_path || '%'
JOIN stock_quant q ON q.location_id = k.id AND q.company_id = p.company
JOIN product_product u ON u.id = q.product_id
JOIN product_template t ON t.id = u.product_tmpl_id
JOIN uom_uom b ON b.id = t.uom_id
GROUP BY k.complete_name, u.id, u.default_code, t.name, b.name
HAVING SUM(q.quantity) <> 0
ORDER BY subcontracting_location, product_code;
