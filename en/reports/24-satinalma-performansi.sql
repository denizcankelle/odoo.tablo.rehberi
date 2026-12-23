-- Purchasing performance: on-time delivery and fill rate by vendor
-- Uses order lines whose due date is in the selected range. A line is on time if the full quantity arrived on or before the due date.
-- Confirmed orders. Receipts are the completed moves linked to the order line; needs the purchase_stock module.
WITH P AS (
    SELECT 1 AS COMPANY, DATE '2026-01-01' AS PERIOD_START, CURRENT_DATE AS PERIOD_END
), ORDER_LINE AS (
    SELECT s.partner_id AS VENDOR, l.id AS ID, CAST(l.date_planned AS date) AS DUE, l.product_qty AS QTY
    FROM P
    JOIN purchase_order s ON s.company_id = P.COMPANY AND s.state = 'purchase'
    JOIN purchase_order_line l ON l.order_id = s.id AND l.product_id IS NOT NULL
    WHERE CAST(l.date_planned AS date) BETWEEN P.PERIOD_START AND P.PERIOD_END AND l.product_qty > 0
), RECEIPTS AS (
    SELECT m.purchase_line_id AS ID, CAST(m.date AS date) AS DOC_DATE, m.quantity AS QTY
    FROM stock_move m
    JOIN stock_location g ON g.id = m.location_dest_id AND g.usage = 'internal'
    WHERE m.state = 'done' AND m.purchase_line_id IS NOT NULL
), SUMMARY AS (
    SELECT s.VENDOR, s.ID, s.DUE, s.QTY,
           COALESCE(SUM(t.QTY), 0) AS RECEIVED_QTY,
           COALESCE(SUM(CASE WHEN t.DOC_DATE <= s.DUE THEN t.QTY END), 0) AS ON_TIME,
           MAX(t.DOC_DATE) AS LAST_RECEIPT
    FROM ORDER_LINE s
    LEFT JOIN RECEIPTS t ON t.ID = s.ID
    GROUP BY s.VENDOR, s.ID, s.DUE, s.QTY
)
SELECT o.VENDOR AS VENDOR_ID, c.name AS VENDOR_NAME,
       COUNT(*) AS ORDER_LINES,
       ROUND(100.0 * SUM(CASE WHEN o.ON_TIME >= o.QTY THEN 1 ELSE 0 END) / COUNT(*), 1) AS ON_TIME_PCT,
       SUM(CASE WHEN o.ON_TIME < o.QTY THEN 1 ELSE 0 END) AS LATE_LINES,
       ROUND(AVG(CASE WHEN o.ON_TIME < o.QTY AND o.LAST_RECEIPT > o.DUE THEN 1.0 * (o.LAST_RECEIPT - o.DUE) END), 1) AS AVG_DELAY_DAYS,
       SUM(o.QTY) AS ORDERED, SUM(o.RECEIVED_QTY) AS RECEIVED,
       ROUND(100.0 * SUM(o.RECEIVED_QTY) / NULLIF(SUM(o.QTY), 0), 1) AS FILL_RATE_PCT
FROM SUMMARY o
JOIN res_partner c ON c.id = o.VENDOR
GROUP BY o.VENDOR, c.name
ORDER BY ON_TIME_PCT, VENDOR_ID;
