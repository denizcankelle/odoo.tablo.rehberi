-- Satış faturalarını kapatan tahsilatlar ve iadeler
-- Bir fatura birden çok ödemeyle, bir ödeme birden çok faturayla eşleşebilir. Tutar şirket para birimindedir.
WITH p AS (
    SELECT 1 AS sirket, DATE '2026-01-01' AS ilk_gun, DATE '2026-12-31' AS son_gun
)
SELECT f.name AS fatura_no, f.invoice_date AS fatura_tarihi, b.date_maturity AS vade, r.name AS musteri,
       k.name AS kapatan_belge, k.date AS kapatma_tarihi,
       CASE WHEN k.move_type = 'out_refund' THEN 'İade faturası'
            WHEN k.origin_payment_id IS NOT NULL OR k.statement_line_id IS NOT NULL THEN 'Tahsilat'
            ELSE 'Diğer kayıt' END AS tur,
       e.amount AS kapatilan_tutar,
       k.date - b.date_maturity AS vadeden_sapma_gun
FROM p
JOIN account_move f ON f.company_id = p.sirket AND f.state = 'posted' AND f.move_type = 'out_invoice'
                   AND f.invoice_date BETWEEN p.ilk_gun AND p.son_gun
JOIN account_move_line b ON b.move_id = f.id AND b.display_type = 'payment_term'
JOIN account_partial_reconcile e ON e.debit_move_id = b.id
JOIN account_move_line a ON a.id = e.credit_move_id
JOIN account_move k ON k.id = a.move_id
LEFT JOIN res_partner r ON r.id = f.commercial_partner_id
ORDER BY f.invoice_date, f.name, k.date, e.id;
