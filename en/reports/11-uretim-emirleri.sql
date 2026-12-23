-- Open manufacturing orders, completed quantity and delays
-- The completed quantity is the total of the completed stock moves that brought in the order's product (excluding by-products).
-- Names are in Turkish (tr_TR) if available, otherwise in English; change the language code if needed.
-- Change the time zone (Europe/Istanbul) if needed.
WITH p AS (
    SELECT 1 AS company, CURRENT_DATE AS as_of
), received AS (
    SELECT o.id, SUM(m.quantity_product_uom) AS quantity
    FROM mrp_production o
    JOIN stock_move m ON m.production_id = o.id AND m.product_id = o.product_id AND m.state = 'done'
    GROUP BY o.id
)
SELECT o.name AS order_no, u.default_code AS product_code,
       COALESCE(t.name ->> 'tr_TR', t.name ->> 'en_US') AS product,
       o.state AS status, o.product_uom_qty AS planned, COALESCE(g.quantity, 0) AS completed,
       CAST(o.date_start AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date) AS start_date,
       CAST(o.date_deadline AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date) AS deadline,
       CASE WHEN CAST(o.date_deadline AS date) < p.as_of THEN 'Overdue' ELSE '' END AS delay
FROM p
JOIN mrp_production o ON o.company_id = p.company AND o.state IN ('confirmed', 'progress', 'to_close')
JOIN product_product u ON u.id = o.product_id
JOIN product_template t ON t.id = u.product_tmpl_id
LEFT JOIN received g ON g.id = o.id
ORDER BY o.date_deadline NULLS LAST, o.name;
