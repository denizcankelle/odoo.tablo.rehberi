-- Trial balance: opening balance, period debit and credit, balance by account
-- year_start is the first day of the fiscal year that contains the first day of the report.
-- Income and expense accounts start from zero every year. The unclosed result of previous years is shown in the last row, so the balances add up to zero.
-- The account code is stored in code_store under the root company's number (18.0 and later).
-- Names are in Turkish (tr_TR) if available, otherwise in English; change the language code if needed.
WITH p AS (
    SELECT 1 AS company, DATE '2026-01-01' AS year_start, DATE '2026-01-01' AS first_day, DATE '2026-12-31' AS last_day
), movement AS (
    SELECT l.account_id, l.date, l.debit, l.credit, l.balance,
           a.account_type LIKE 'income%' OR a.account_type LIKE 'expense%' AS is_income_statement
    FROM p
    JOIN account_move_line l ON l.company_id = p.company AND l.date <= p.last_day
    JOIN account_account a ON a.id = l.account_id
    WHERE l.parent_state = 'posted'
), totals AS (
    SELECT h.account_id,
           SUM(CASE WHEN h.date < p.first_day THEN h.balance ELSE 0 END) AS opening,
           SUM(CASE WHEN h.date >= p.first_day THEN h.debit ELSE 0 END)  AS debit,
           SUM(CASE WHEN h.date >= p.first_day THEN h.credit ELSE 0 END) AS credit,
           SUM(h.balance)                                              AS balance
    FROM movement h
    CROSS JOIN p
    WHERE NOT h.is_income_statement OR h.date >= p.year_start
    GROUP BY h.account_id
)
SELECT a.code_store ->> split_part(s.parent_path, '/', 1) AS account_code,
       COALESCE(a.name ->> 'tr_TR', a.name ->> 'en_US')   AS account_name,
       t.opening, t.debit, t.credit, t.balance
FROM totals t
JOIN account_account a ON a.id = t.account_id
CROSS JOIN p
JOIN res_company s ON s.id = p.company
UNION ALL
SELECT NULL, 'Unclosed result of previous years', SUM(h.balance), 0, 0, SUM(h.balance)
FROM movement h
CROSS JOIN p
WHERE h.is_income_statement AND h.date < p.year_start
HAVING SUM(h.balance) <> 0
ORDER BY account_code NULLS LAST;
