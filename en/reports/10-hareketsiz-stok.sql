-- Idle stock: products on hand with no outgoing move for longer than the selected number of days
-- Outgoing: a completed move from an internal location to a customer, production or vendor. Transfers and count differences do not count.
-- Products whose last incoming move is also more recent than this period are not listed.
-- Names are in Turkish (tr_TR) if available, otherwise in English; change the language code if needed.
WITH p AS (
    SELECT 1 AS company, 180 AS days, CURRENT_DATE AS as_of
), stock AS (
    SELECT q.product_id, SUM(q.quantity) AS on_hand
    FROM p
    JOIN stock_quant q ON q.company_id = p.company
    JOIN stock_location k ON k.id = q.location_id AND k.usage = 'internal'
    GROUP BY q.product_id
    HAVING SUM(q.quantity) > 0
), movement AS (
    SELECT m.product_id,
           MAX(CASE WHEN c.usage = 'internal' AND g.usage IN ('customer', 'production', 'supplier') THEN m.date END) AS last_out,
           MAX(CASE WHEN g.usage = 'internal' AND c.usage NOT IN ('internal', 'transit') THEN m.date END) AS last_in
    FROM p
    JOIN stock_move m ON m.company_id = p.company AND m.state = 'done'
    JOIN stock_location c ON c.id = m.location_id
    JOIN stock_location g ON g.id = m.location_dest_id
    GROUP BY m.product_id
)
SELECT u.default_code AS product_code, COALESCE(t.name ->> 'tr_TR', t.name ->> 'en_US') AS product,
       s.on_hand, CAST(h.last_in AS date) AS last_in, CAST(h.last_out AS date) AS last_out,
       p.as_of - CAST(COALESCE(h.last_out, h.last_in) AS date) AS idle_days
FROM stock s
CROSS JOIN p
JOIN product_product u ON u.id = s.product_id
JOIN product_template t ON t.id = u.product_tmpl_id
LEFT JOIN movement h ON h.product_id = s.product_id
WHERE COALESCE(CAST(h.last_out AS date), DATE '1900-01-01') < p.as_of - p.days
  AND COALESCE(CAST(h.last_in AS date), DATE '1900-01-01') < p.as_of - p.days
ORDER BY idle_days DESC NULLS FIRST, product_code;
