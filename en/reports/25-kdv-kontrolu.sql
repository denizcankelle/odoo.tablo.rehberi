-- VAT check: recorded VAT against the VAT calculated from base and rate
-- Lists only rows whose difference is above TOLERANCE. An empty result means no differences.
-- Reads the tax lines of invoices and credit notes. Only percentage taxes are compared; differences are normal for split taxes such as withholding.
WITH P AS (
    SELECT 1 AS COMPANY, DATE '2026-01-01' AS PERIOD_START, DATE '2026-12-31' AS PERIOD_END, 0.05 AS TOLERANCE
), TAX_LINES AS (
    SELECT m.name AS DOC_NO, m.invoice_date AS DOC_DATE, c.name AS PARTNER, v.amount AS RATE, ABS(l.tax_base_amount) AS TAX_BASE_AMT, ABS(l.balance) AS VAT_AMT
    FROM P
    JOIN account_move m ON m.company_id = P.COMPANY AND m.invoice_date BETWEEN P.PERIOD_START AND P.PERIOD_END
    JOIN account_move_line l ON l.move_id = m.id AND l.tax_line_id IS NOT NULL
    JOIN account_tax v ON v.id = l.tax_line_id AND v.amount_type = 'percent'
    LEFT JOIN res_partner c ON c.id = m.partner_id
    WHERE m.state = 'posted' AND m.move_type IN ('out_invoice', 'out_refund', 'in_invoice', 'in_refund')
)
SELECT v.DOC_NO AS DOCUMENT_NO, v.DOC_DATE AS DOCUMENT_DATE, v.PARTNER AS PARTNER_NAME,
       v.RATE AS VAT_RATE, v.TAX_BASE_AMT AS TAX_BASE, v.VAT_AMT AS RECORDED_VAT,
       ROUND(v.TAX_BASE_AMT * v.RATE / 100, 2) AS CALCULATED_VAT,
       ROUND(v.VAT_AMT - v.TAX_BASE_AMT * v.RATE / 100, 2) AS DIFFERENCE
FROM TAX_LINES v
CROSS JOIN P
WHERE ABS(v.VAT_AMT - v.TAX_BASE_AMT * v.RATE / 100) > P.TOLERANCE
ORDER BY DOCUMENT_DATE, DOCUMENT_NO;
