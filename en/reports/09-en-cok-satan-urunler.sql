-- Best-selling products: quantity and amount after credit notes
-- The quantity is converted from the invoice line's unit to the product's base unit. The conversion is for 19.0 and later;
-- in 18.0 uom_uom.factor has the inverse meaning, so write l.quantity * b.factor / a.factor there.
-- Names are in Turkish (tr_TR) if available, otherwise in English; change the language code if needed.
WITH p AS (
    SELECT 1 AS company, DATE '2026-01-01' AS first_day, DATE '2026-12-31' AS last_day
)
SELECT u.default_code AS product_code, COALESCE(t.name ->> 'tr_TR', t.name ->> 'en_US') AS product,
       ROUND(SUM(CASE WHEN m.move_type = 'out_refund' THEN -1 ELSE 1 END
                 * l.quantity * COALESCE(a.factor / b.factor, 1)), 3) AS net_qty,
       COALESCE(b.name ->> 'tr_TR', b.name ->> 'en_US') AS unit,
       SUM(-l.balance) AS net_amount
FROM p
JOIN account_move m ON m.company_id = p.company AND m.invoice_date BETWEEN p.first_day AND p.last_day
JOIN account_move_line l ON l.move_id = m.id AND l.display_type = 'product'
JOIN product_product u ON u.id = l.product_id
JOIN product_template t ON t.id = u.product_tmpl_id
JOIN uom_uom b ON b.id = t.uom_id
LEFT JOIN uom_uom a ON a.id = l.product_uom_id
WHERE m.state = 'posted'
  AND m.move_type IN ('out_invoice', 'out_receipt', 'out_refund')
GROUP BY u.id, u.default_code, t.name, b.name
ORDER BY net_amount DESC, product_code
LIMIT 50;
