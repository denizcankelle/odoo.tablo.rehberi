-- Müşteri açık kalemleri ve yaşlandırma (vadeye göre)
-- Kaynak: alacak hesaplarındaki kapanmamış muhasebe kalemleri. Tutarlar şirket para birimindedir.
-- Bugünkü durumu verir; geçmiş bir tarihteki açık kalemler için kapamaların tarihi (account_partial_reconcile.max_date) de gerekir.
-- Kapatılmamış tahsilat ve iadeler eksi tutarla, kendi tarihlerine göre dağılıma girer.
WITH p AS (
    SELECT 1 AS sirket, CURRENT_DATE AS tarih
), kalem AS (
    SELECT l.partner_id, l.amount_residual AS tutar,
           p.tarih - COALESCE(l.date_maturity, l.date) AS gecikme
    FROM p
    JOIN account_move_line l ON l.company_id = p.sirket
    JOIN account_account a ON a.id = l.account_id
    WHERE l.parent_state = 'posted'
      AND a.account_type = 'asset_receivable'
      AND l.amount_residual <> 0
)
SELECT k.partner_id AS cari_no, r.name AS cari,
       SUM(k.tutar)                                                         AS acik_toplam,
       SUM(CASE WHEN k.gecikme <= 0 THEN k.tutar ELSE 0 END)                AS vadesi_gelmeyen,
       SUM(CASE WHEN k.gecikme BETWEEN 1 AND 30 THEN k.tutar ELSE 0 END)    AS gun_1_30,
       SUM(CASE WHEN k.gecikme BETWEEN 31 AND 60 THEN k.tutar ELSE 0 END)   AS gun_31_60,
       SUM(CASE WHEN k.gecikme BETWEEN 61 AND 90 THEN k.tutar ELSE 0 END)   AS gun_61_90,
       SUM(CASE WHEN k.gecikme > 90 THEN k.tutar ELSE 0 END)                AS gun_90_ustu
FROM kalem k
LEFT JOIN res_partner r ON r.id = k.partner_id
GROUP BY k.partner_id, r.name
ORDER BY acik_toplam DESC, cari;
