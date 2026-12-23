-- Stock that has expired or is about to expire (by lot)
-- Works if expiration dates are tracked on products (product_expiry module).
-- The quantity is in the product's base unit of measure. days sets how many days ahead to look.
-- Names are in Turkish (tr_TR) if available, otherwise in English; change the language code if needed.
-- Change the time zone (Europe/Istanbul) if needed.
WITH p AS (
    SELECT 1 AS company, 60 AS days, CURRENT_DATE AS as_of
), lot AS (
    SELECT id, name, product_id, CAST(expiration_date AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date) AS expiry_date
    FROM stock_lot
    WHERE expiration_date IS NOT NULL
)
SELECT u.default_code AS product_code, COALESCE(t.name ->> 'tr_TR', t.name ->> 'en_US') AS product,
       l.name AS lot_no, k.complete_name AS location, SUM(q.quantity) AS quantity,
       l.expiry_date AS expiration_date, l.expiry_date - p.as_of AS days_left,
       CASE WHEN l.expiry_date < p.as_of THEN 'Expired' ELSE 'Expiring soon' END AS status
FROM p
JOIN stock_quant q ON q.company_id = p.company
JOIN stock_location k ON k.id = q.location_id AND k.usage = 'internal'
JOIN lot l ON l.id = q.lot_id AND l.expiry_date <= p.as_of + p.days
JOIN product_product u ON u.id = q.product_id
JOIN product_template t ON t.id = u.product_tmpl_id
GROUP BY u.default_code, t.name, l.name, k.complete_name, l.expiry_date, p.as_of
HAVING SUM(q.quantity) > 0
ORDER BY l.expiry_date, product_code, lot_no;
