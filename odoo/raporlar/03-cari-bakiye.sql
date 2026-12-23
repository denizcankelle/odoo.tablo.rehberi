-- Cari bakiyeleri (seçilen tarihe kadar)
-- Müşteri ve tedarikçi hesapları birlikte: bakiye artıysa cari size borçludur, eksiyse siz borçlusunuz.
-- Kapatma durumuna bakmaz, bütün kaydedilmiş kalemleri toplar; geçmiş tarih için de doğrudur.
WITH p AS (
    SELECT 1 AS sirket, CURRENT_DATE AS tarih
)
SELECT r.id AS cari_no, r.ref AS cari_kod, r.name AS cari,
       SUM(l.debit) AS borc, SUM(l.credit) AS alacak, SUM(l.balance) AS bakiye,
       SUM(CASE WHEN a.account_type = 'asset_receivable' THEN l.balance ELSE 0 END) AS musteri_bakiyesi,
       SUM(CASE WHEN a.account_type = 'liability_payable' THEN l.balance ELSE 0 END) AS tedarikci_bakiyesi
FROM p
JOIN account_move_line l ON l.company_id = p.sirket AND l.date <= p.tarih
JOIN account_account a ON a.id = l.account_id
JOIN res_partner r ON r.id = l.partner_id
WHERE l.parent_state = 'posted'
  AND a.account_type IN ('asset_receivable', 'liability_payable')
GROUP BY r.id, r.ref, r.name
HAVING SUM(l.balance) <> 0
ORDER BY bakiye DESC, cari;
