-- Unpaid vendor bills (by due date)
-- Each bill is one row. For bills with installments, the due date is the last installment; use account_move_line.date_maturity to see each installment.
-- Remaining amounts are in the bill's own currency; the last amount column is in the company currency, with payables shown as positive.
WITH p AS (
    SELECT 1 AS company, CURRENT_DATE AS as_of
)
SELECT m.name AS document_no, m.ref AS vendor_invoice_no, r.name AS vendor,
       m.invoice_date AS invoice_date, m.invoice_date_due AS due_date,
       p.as_of - m.invoice_date_due AS days_overdue,
       m.amount_total AS amount, m.amount_residual AS remaining, c.name AS currency,
       -m.amount_residual_signed AS remaining_company_currency,
       m.payment_state AS payment_status
FROM p
JOIN account_move m ON m.company_id = p.company
JOIN res_partner r ON r.id = m.commercial_partner_id
JOIN res_currency c ON c.id = m.currency_id
WHERE m.state = 'posted'
  AND m.move_type = 'in_invoice'
  AND m.payment_state IN ('not_paid', 'partial')
ORDER BY m.invoice_date_due, m.name;
