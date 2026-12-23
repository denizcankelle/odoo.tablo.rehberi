-- Kasa (POS) günlük tahsilatı: satış noktası ve ödeme yöntemine göre
-- Gün, İstanbul saatine göre belirlenir. İadeler ve para üstü eksi satır olduğu için kendiliğinden düşülür.
WITH p AS (
    SELECT 1 AS sirket, DATE '2026-01-01' AS ilk_gun, DATE '2026-12-31' AS son_gun
), odeme AS (
    SELECT CAST(s.date_order AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date) AS gun,
           s.config_id, s.id AS siparis, o.payment_method_id, o.amount
    FROM p
    JOIN pos_order s ON s.company_id = p.sirket AND s.state IN ('paid', 'done')
    JOIN pos_payment o ON o.pos_order_id = s.id
)
SELECT x.gun, COALESCE(k.name ->> 'tr_TR', k.name ->> 'en_US') AS satis_noktasi, COALESCE(y.name ->> 'tr_TR', y.name ->> 'en_US') AS odeme_yontemi,
       COUNT(DISTINCT x.siparis) AS siparis_sayisi, SUM(x.amount) AS tutar
FROM odeme x
JOIN p ON x.gun BETWEEN p.ilk_gun AND p.son_gun
JOIN pos_config k ON k.id = x.config_id
JOIN pos_payment_method y ON y.id = x.payment_method_id
GROUP BY x.gun, k.name, y.name
ORDER BY x.gun, satis_noktasi, odeme_yontemi;
