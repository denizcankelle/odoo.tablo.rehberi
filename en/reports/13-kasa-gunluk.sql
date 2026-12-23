-- Daily point of sale (POS) takings by point of sale and payment method
-- The day is based on Istanbul time. Refunds and change are negative rows, so they are deducted automatically.
-- Names are in Turkish (tr_TR) if available, otherwise in English; change the language code if needed.
-- Change the time zone (Europe/Istanbul) if needed.
WITH p AS (
    SELECT 1 AS company, DATE '2026-01-01' AS first_day, DATE '2026-12-31' AS last_day
), payments AS (
    SELECT CAST(s.date_order AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date) AS day,
           s.config_id, s.id AS order_id, o.payment_method_id, o.amount
    FROM p
    JOIN pos_order s ON s.company_id = p.company AND s.state IN ('paid', 'done')
    JOIN pos_payment o ON o.pos_order_id = s.id
)
SELECT x.day, COALESCE(k.name ->> 'tr_TR', k.name ->> 'en_US') AS point_of_sale, COALESCE(y.name ->> 'tr_TR', y.name ->> 'en_US') AS payment_method,
       COUNT(DISTINCT x.order_id) AS order_count, SUM(x.amount) AS amount
FROM payments x
JOIN p ON x.day BETWEEN p.first_day AND p.last_day
JOIN pos_config k ON k.id = x.config_id
JOIN pos_payment_method y ON y.id = x.payment_method_id
GROUP BY x.day, k.name, y.name
ORDER BY x.day, point_of_sale, payment_method;
