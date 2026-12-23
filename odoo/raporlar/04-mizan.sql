-- Mizan: hesap bazında devir, dönem borç ve alacak, bakiye
-- yil_basi, raporun ilk gününün bulunduğu mali yılın ilk günüdür.
-- Gelir ve gider hesapları her yıl sıfırdan başlar. Önceki yılların kapatılmamış sonucu son satırda gösterilir, böylece bakiyeler toplamı sıfır olur.
-- Hesap kodu code_store içinde kök şirketin numarasıyla durur (18.0 ve sonrası).
WITH p AS (
    SELECT 1 AS sirket, DATE '2026-01-01' AS yil_basi, DATE '2026-01-01' AS ilk_gun, DATE '2026-12-31' AS son_gun
), hareket AS (
    SELECT l.account_id, l.date, l.debit, l.credit, l.balance,
           a.account_type LIKE 'income%' OR a.account_type LIKE 'expense%' AS sonuc_hesabi
    FROM p
    JOIN account_move_line l ON l.company_id = p.sirket AND l.date <= p.son_gun
    JOIN account_account a ON a.id = l.account_id
    WHERE l.parent_state = 'posted'
), toplam AS (
    SELECT h.account_id,
           SUM(CASE WHEN h.date < p.ilk_gun THEN h.balance ELSE 0 END) AS devir,
           SUM(CASE WHEN h.date >= p.ilk_gun THEN h.debit ELSE 0 END)  AS borc,
           SUM(CASE WHEN h.date >= p.ilk_gun THEN h.credit ELSE 0 END) AS alacak,
           SUM(h.balance)                                              AS bakiye
    FROM hareket h
    CROSS JOIN p
    WHERE NOT h.sonuc_hesabi OR h.date >= p.yil_basi
    GROUP BY h.account_id
)
SELECT a.code_store ->> split_part(s.parent_path, '/', 1) AS hesap_kodu,
       COALESCE(a.name ->> 'tr_TR', a.name ->> 'en_US')   AS hesap_adi,
       t.devir, t.borc, t.alacak, t.bakiye
FROM toplam t
JOIN account_account a ON a.id = t.account_id
CROSS JOIN p
JOIN res_company s ON s.id = p.sirket
UNION ALL
SELECT NULL, 'Önceki yılların kapatılmamış sonucu', SUM(h.balance), 0, 0, SUM(h.balance)
FROM hareket h
CROSS JOIN p
WHERE h.sonuc_hesabi AND h.date < p.yil_basi
HAVING SUM(h.balance) <> 0
ORDER BY hesap_kodu NULLS LAST;
