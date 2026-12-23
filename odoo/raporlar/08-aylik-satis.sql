-- Aylık net satış: faturalar eksi iadeler (vergi hariç, şirket para birimi)
-- balance alanı satışta eksidir (gelir hesabı alacak çalışır), bu yüzden işareti çevrilir.
-- 20.0'da kasa (POS) oturumlarının kapanış belgeleri de satış faturası türündedir, burada yer alır.
-- 19.0 ve öncesinde onlar 'entry' türündedir ve bu rapora girmez.
WITH p AS (
    SELECT 1 AS sirket, DATE '2026-01-01' AS ilk_gun, DATE '2026-12-31' AS son_gun
)
SELECT to_char(m.invoice_date, 'YYYY-MM') AS ay,
       COUNT(DISTINCT CASE WHEN m.move_type <> 'out_refund' THEN m.id END) AS fatura_sayisi,
       SUM(CASE WHEN m.move_type <> 'out_refund' THEN -l.balance ELSE 0 END) AS satis,
       SUM(CASE WHEN m.move_type = 'out_refund' THEN l.balance ELSE 0 END)   AS iade,
       SUM(-l.balance) AS net_satis
FROM p
JOIN account_move m ON m.company_id = p.sirket AND m.invoice_date BETWEEN p.ilk_gun AND p.son_gun
JOIN account_move_line l ON l.move_id = m.id AND l.display_type = 'product'
WHERE m.state = 'posted'
  AND m.move_type IN ('out_invoice', 'out_receipt', 'out_refund')
GROUP BY to_char(m.invoice_date, 'YYYY-MM')
ORDER BY ay;
