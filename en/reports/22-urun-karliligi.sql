-- Item profitability: net sales, cost, profit and margin
-- From the lines of confirmed orders; needs the sale_margin module. Returns and undelivered quantities are not deducted. Quantity is in the unit of the line.
WITH P AS (
    SELECT 1 AS COMPANY, DATE '2026-01-01' AS PERIOD_START, DATE '2026-12-31' AS PERIOD_END
), PROFITABILITY AS (
    SELECT l.product_id AS ITEM, SUM(l.product_uom_qty) AS QTY,
           ROUND(CAST(SUM(l.price_subtotal / COALESCE(NULLIF(s.currency_rate, 0), 1)) AS numeric), 2) AS SALES,
           ROUND(CAST(SUM(l.purchase_price * l.product_uom_qty / COALESCE(NULLIF(s.currency_rate, 0), 1)) AS numeric), 2) AS COST
    FROM P
    JOIN sale_order s ON s.company_id = P.COMPANY AND s.date_order >= P.PERIOD_START AND s.date_order < P.PERIOD_END + 1
    JOIN sale_order_line l ON l.order_id = s.id
    WHERE s.state = 'sale' AND l.display_type IS NULL AND l.is_downpayment IS NOT TRUE AND l.product_id IS NOT NULL
    GROUP BY l.product_id
)
SELECT u.default_code AS ITEM_CODE, COALESCE(t.name ->> 'tr_TR', t.name ->> 'en_US') AS ITEM_NAME,
       k.QTY AS NET_QUANTITY, k.SALES AS NET_SALES, k.COST AS COST,
       k.SALES - k.COST AS PROFIT,
       ROUND(100.0 * (k.SALES - k.COST) / NULLIF(k.SALES, 0), 1) AS MARGIN_PCT
FROM PROFITABILITY k
JOIN product_product u ON u.id = k.ITEM
JOIN product_template t ON t.id = u.product_tmpl_id
ORDER BY PROFIT DESC, ITEM_CODE;
