-- Purchase order lines not yet received, and delays
-- Quantities are in the line's own unit of measure. The remaining amount excludes tax and is in the order currency.
-- Names are in Turkish (tr_TR) if available, otherwise in English; change the language code if needed.
-- Change the time zone (Europe/Istanbul) if needed.
WITH p AS (
    SELECT 1 AS company, CURRENT_DATE AS as_of
)
SELECT s.name AS order_no, r.name AS vendor, u.default_code AS product_code,
       COALESCE(t.name ->> 'tr_TR', t.name ->> 'en_US') AS product,
       CAST(l.date_planned AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date) AS expected_date,
       GREATEST(p.as_of - CAST(l.date_planned AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date), 0) AS days_overdue,
       l.product_qty AS ordered_qty, l.qty_received AS received_qty,
       l.product_qty - l.qty_received AS remaining_qty,
       ROUND(CAST(l.price_subtotal * (l.product_qty - l.qty_received) / l.product_qty AS numeric), 2) AS remaining_amount,
       c.name AS currency
FROM p
JOIN purchase_order s ON s.company_id = p.company AND s.state = 'purchase'
JOIN purchase_order_line l ON l.order_id = s.id AND l.display_type IS NULL
JOIN product_product u ON u.id = l.product_id
JOIN product_template t ON t.id = u.product_tmpl_id AND t.type <> 'service'
JOIN res_partner r ON r.id = s.partner_id
JOIN res_currency c ON c.id = s.currency_id
WHERE l.product_qty > l.qty_received
ORDER BY expected_date, order_no, l.id;
