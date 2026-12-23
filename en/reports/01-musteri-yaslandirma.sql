-- Customer open items and aging (by due date)
-- Source: unreconciled journal items on receivable accounts. Amounts are in the company currency.
-- Shows today's situation; open items as of a past date also require the reconciliation dates (account_partial_reconcile.max_date).
-- Unreconciled payments and credit notes enter the aging as negative amounts, based on their own dates.
WITH p AS (
    SELECT 1 AS company, CURRENT_DATE AS as_of
), item AS (
    SELECT l.partner_id, l.amount_residual AS amount,
           p.as_of - COALESCE(l.date_maturity, l.date) AS days_late
    FROM p
    JOIN account_move_line l ON l.company_id = p.company
    JOIN account_account a ON a.id = l.account_id
    WHERE l.parent_state = 'posted'
      AND a.account_type = 'asset_receivable'
      AND l.amount_residual <> 0
)
SELECT k.partner_id AS partner_no, r.name AS partner,
       SUM(k.amount)                                                         AS total_open,
       SUM(CASE WHEN k.days_late <= 0 THEN k.amount ELSE 0 END)                AS not_due,
       SUM(CASE WHEN k.days_late BETWEEN 1 AND 30 THEN k.amount ELSE 0 END)    AS days_1_30,
       SUM(CASE WHEN k.days_late BETWEEN 31 AND 60 THEN k.amount ELSE 0 END)   AS days_31_60,
       SUM(CASE WHEN k.days_late BETWEEN 61 AND 90 THEN k.amount ELSE 0 END)   AS days_61_90,
       SUM(CASE WHEN k.days_late > 90 THEN k.amount ELSE 0 END)                AS over_90_days
FROM item k
LEFT JOIN res_partner r ON r.id = k.partner_id
GROUP BY k.partner_id, r.name
ORDER BY total_open DESC, partner;
