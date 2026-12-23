-- Customer and vendor balances (up to the selected date)
-- Receivable and payable accounts together: if the balance is positive the partner owes you, if negative you owe them.
-- Ignores the reconciliation status and adds up all posted items; also correct for past dates.
WITH p AS (
    SELECT 1 AS company, CURRENT_DATE AS as_of
)
SELECT r.id AS partner_no, r.ref AS partner_code, r.name AS partner,
       SUM(l.debit) AS debit, SUM(l.credit) AS credit, SUM(l.balance) AS balance,
       SUM(CASE WHEN a.account_type = 'asset_receivable' THEN l.balance ELSE 0 END) AS customer_balance,
       SUM(CASE WHEN a.account_type = 'liability_payable' THEN l.balance ELSE 0 END) AS vendor_balance
FROM p
JOIN account_move_line l ON l.company_id = p.company AND l.date <= p.as_of
JOIN account_account a ON a.id = l.account_id
JOIN res_partner r ON r.id = l.partner_id
WHERE l.parent_state = 'posted'
  AND a.account_type IN ('asset_receivable', 'liability_payable')
GROUP BY r.id, r.ref, r.name
HAVING SUM(l.balance) <> 0
ORDER BY balance DESC, partner;
