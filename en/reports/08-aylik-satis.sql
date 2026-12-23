-- Monthly net sales: invoices minus credit notes (excluding tax, company currency)
-- The balance field is negative for sales (income accounts carry credit balances), so its sign is reversed.
-- In 20.0 the closing documents of POS sessions are also customer invoices and are included here.
-- In 19.0 and earlier they are of type 'entry' and are not included in this report.
WITH p AS (
    SELECT 1 AS company, DATE '2026-01-01' AS first_day, DATE '2026-12-31' AS last_day
)
SELECT to_char(m.invoice_date, 'YYYY-MM') AS month,
       COUNT(DISTINCT CASE WHEN m.move_type <> 'out_refund' THEN m.id END) AS invoice_count,
       SUM(CASE WHEN m.move_type <> 'out_refund' THEN -l.balance ELSE 0 END) AS sales,
       SUM(CASE WHEN m.move_type = 'out_refund' THEN l.balance ELSE 0 END)   AS credit_notes,
       SUM(-l.balance) AS net_sales
FROM p
JOIN account_move m ON m.company_id = p.company AND m.invoice_date BETWEEN p.first_day AND p.last_day
JOIN account_move_line l ON l.move_id = m.id AND l.display_type = 'product'
WHERE m.state = 'posted'
  AND m.move_type IN ('out_invoice', 'out_receipt', 'out_refund')
GROUP BY to_char(m.invoice_date, 'YYYY-MM')
ORDER BY month;
