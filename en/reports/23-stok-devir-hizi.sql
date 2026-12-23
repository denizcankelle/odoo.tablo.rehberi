-- Inventory turnover: issues divided by average stock, and days on hand
-- Average stock = (opening + closing) / 2, in quantity. DAYS is the number of days in the period.
-- From completed stock moves. Issues: moved from stock to customers and production, minus what came back. Quantity is in the unit of the move; convert it if you use other units.
WITH P AS (
    SELECT 1 AS COMPANY, DATE '2026-01-01' AS PERIOD_START, DATE '2026-12-31' AS PERIOD_END, 365 AS DAYS
), MOVEMENTS AS (
    SELECT m.product_id, CAST(m.date AS date) AS DOC_DATE, m.quantity,
           CASE WHEN g.usage = 'internal' THEN 1 ELSE 0 END - CASE WHEN c.usage = 'internal' THEN 1 ELSE 0 END AS DIRECTION,
           CASE WHEN c.usage IN ('customer', 'production') OR g.usage IN ('customer', 'production') THEN 1 ELSE 0 END AS IS_ISSUE
    FROM P
    JOIN stock_move m ON m.company_id = P.COMPANY AND m.state = 'done' AND m.date < P.PERIOD_END + 1
    JOIN stock_location c ON c.id = m.location_id
    JOIN stock_location g ON g.id = m.location_dest_id
), STOCK_SUMMARY AS (
    SELECT h.product_id AS ITEM,
           SUM(CASE WHEN h.DOC_DATE < P.PERIOD_START THEN h.DIRECTION * h.quantity ELSE 0 END) AS OPENING_QTY,
           SUM(h.DIRECTION * h.quantity) AS CLOSING_QTY,
           SUM(CASE WHEN h.DOC_DATE >= P.PERIOD_START THEN -h.DIRECTION * h.IS_ISSUE * h.quantity ELSE 0 END) AS ISSUED_QTY
    FROM MOVEMENTS h
    CROSS JOIN P
    GROUP BY h.product_id
)
SELECT u.default_code AS ITEM_CODE, COALESCE(t.name ->> 'tr_TR', t.name ->> 'en_US') AS ITEM_NAME,
       k.OPENING_QTY AS OPENING, k.CLOSING_QTY AS CLOSING, k.ISSUED_QTY AS ISSUED,
       ROUND(k.ISSUED_QTY / NULLIF((k.OPENING_QTY + k.CLOSING_QTY) / 2.0, 0), 2) AS TURNOVER,
       ROUND(P.DAYS * (k.OPENING_QTY + k.CLOSING_QTY) / 2.0 / NULLIF(k.ISSUED_QTY, 0), 0) AS DAYS_ON_HAND
FROM STOCK_SUMMARY k
CROSS JOIN P
JOIN product_product u ON u.id = k.ITEM
JOIN product_template t ON t.id = u.product_tmpl_id
WHERE k.ISSUED_QTY <> 0 OR k.OPENING_QTY <> 0 OR k.CLOSING_QTY <> 0
ORDER BY TURNOVER DESC NULLS LAST, ITEM_CODE;
