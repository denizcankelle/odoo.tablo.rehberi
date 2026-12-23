-- Undelivered sales order lines
-- Services, section lines and note lines are excluded. Quantities are in the line's own unit of measure.
-- The remaining amount excludes tax and is in the order currency. Dates are stored in UTC and converted to Istanbul time.
-- Names are in Turkish (tr_TR) if available, otherwise in English; change the language code if needed.
-- Change the time zone (Europe/Istanbul) if needed.
WITH p AS (
    SELECT 1 AS company, CURRENT_DATE AS as_of
)
SELECT s.name AS order_no,
       CAST(s.date_order AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date) AS order_date,
       CAST(s.commitment_date AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date) AS promised_date,
       r.name AS customer, u.default_code AS product_code,
       COALESCE(t.name ->> 'tr_TR', t.name ->> 'en_US') AS product,
       l.product_uom_qty AS ordered_qty, l.qty_delivered AS delivered_qty,
       l.product_uom_qty - l.qty_delivered AS remaining_qty,
       ROUND((l.product_uom_qty - l.qty_delivered) * l.price_reduce_taxexcl, 2) AS remaining_amount,
       c.name AS currency,
       CASE WHEN s.commitment_date < p.as_of THEN 'Overdue' ELSE '' END AS status
FROM p
JOIN sale_order s ON s.company_id = p.company AND s.state = 'sale'
JOIN sale_order_line l ON l.order_id = s.id AND l.display_type IS NULL
JOIN product_product u ON u.id = l.product_id
JOIN product_template t ON t.id = u.product_tmpl_id AND t.type <> 'service'
JOIN res_partner r ON r.id = s.partner_id
JOIN res_currency c ON c.id = s.currency_id
WHERE l.product_uom_qty > l.qty_delivered
ORDER BY s.commitment_date NULLS LAST, s.name, l.sequence, l.id;
