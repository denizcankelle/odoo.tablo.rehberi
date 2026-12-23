-- KDV kontrolü: matrah ve orandan hesaplanan KDV ile kayıtlı KDV'nin farkı
-- Yalnızca farkı TOLERANS değerini aşan satırlar gelir. Sonuç boşsa fark yoktur.
-- Fatura ve dekontların vergi satırları okunur. Yalnızca yüzde türündeki vergiler karşılaştırılır; tevkifat gibi bölünen vergilerde fark çıkması olağandır.
WITH P AS (
    SELECT 1 AS SIRKET, DATE '2026-01-01' AS BAS, DATE '2026-12-31' AS BIT, 0.05 AS TOLERANS
), VERGI AS (
    SELECT m.name AS BELGE, m.invoice_date AS TARIH, c.name AS CARI, v.amount AS ORAN, ABS(l.tax_base_amount) AS MATRAH, ABS(l.balance) AS KDV
    FROM P
    JOIN account_move m ON m.company_id = P.SIRKET AND m.invoice_date BETWEEN P.BAS AND P.BIT
    JOIN account_move_line l ON l.move_id = m.id AND l.tax_line_id IS NOT NULL
    JOIN account_tax v ON v.id = l.tax_line_id AND v.amount_type = 'percent'
    LEFT JOIN res_partner c ON c.id = m.partner_id
    WHERE m.state = 'posted' AND m.move_type IN ('out_invoice', 'out_refund', 'in_invoice', 'in_refund')
)
SELECT v.BELGE AS BELGE_NO, v.TARIH AS BELGE_TARIHI, v.CARI AS CARI_ADI,
       v.ORAN AS KDV_ORANI, v.MATRAH AS MATRAH, v.KDV AS KAYITLI_KDV,
       ROUND(v.MATRAH * v.ORAN / 100, 2) AS HESAPLANAN_KDV,
       ROUND(v.KDV - v.MATRAH * v.ORAN / 100, 2) AS FARK
FROM VERGI v
CROSS JOIN P
WHERE ABS(v.KDV - v.MATRAH * v.ORAN / 100) > P.TOLERANS
ORDER BY BELGE_TARIHI, BELGE_NO;
