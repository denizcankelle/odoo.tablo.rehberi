-- Ödenmemiş alış faturaları (vade sırasıyla)
-- Her fatura tek satırdır. Taksitli faturalarda vade en son taksittir; taksit bazında bakmak için account_move_line.date_maturity kullanın.
-- Kalan tutarlar faturanın kendi para birimindedir; son sütun şirket para birimidir ve borç artı gösterilir.
WITH p AS (
    SELECT 1 AS sirket, CURRENT_DATE AS tarih
)
SELECT m.name AS belge_no, m.ref AS tedarikci_fatura_no, r.name AS tedarikci,
       m.invoice_date AS fatura_tarihi, m.invoice_date_due AS vade,
       p.tarih - m.invoice_date_due AS gecikme_gun,
       m.amount_total AS tutar, m.amount_residual AS kalan, c.name AS para_birimi,
       -m.amount_residual_signed AS kalan_sirket_pb,
       m.payment_state AS odeme_durumu
FROM p
JOIN account_move m ON m.company_id = p.sirket
JOIN res_partner r ON r.id = m.commercial_partner_id
JOIN res_currency c ON c.id = m.currency_id
WHERE m.state = 'posted'
  AND m.move_type = 'in_invoice'
  AND m.payment_state IN ('not_paid', 'partial')
ORDER BY m.invoice_date_due, m.name;
