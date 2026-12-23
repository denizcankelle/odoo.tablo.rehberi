-- Payments and credit notes that settled customer invoices
-- An invoice can be matched with several payments, and a payment with several invoices. The amount is in the company currency.
WITH p AS (
    SELECT 1 AS company, DATE '2026-01-01' AS first_day, DATE '2026-12-31' AS last_day
)
SELECT f.name AS invoice_no, f.invoice_date AS invoice_date, b.date_maturity AS due_date, r.name AS customer,
       k.name AS settling_document, k.date AS settlement_date,
       CASE WHEN k.move_type = 'out_refund' THEN 'Credit note'
            WHEN k.origin_payment_id IS NOT NULL OR k.statement_line_id IS NOT NULL THEN 'Payment'
            ELSE 'Other entry' END AS type,
       e.amount AS settled_amount,
       k.date - b.date_maturity AS days_from_due_date
FROM p
JOIN account_move f ON f.company_id = p.company AND f.state = 'posted' AND f.move_type = 'out_invoice'
                   AND f.invoice_date BETWEEN p.first_day AND p.last_day
JOIN account_move_line b ON b.move_id = f.id AND b.display_type = 'payment_term'
JOIN account_partial_reconcile e ON e.debit_move_id = b.id
JOIN account_move_line a ON a.id = e.credit_move_id
JOIN account_move k ON k.id = a.move_id
LEFT JOIN res_partner r ON r.id = f.commercial_partner_id
ORDER BY f.invoice_date, f.name, k.date, e.id;
