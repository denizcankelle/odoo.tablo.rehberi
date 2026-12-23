-- Yemek siparişi: çalışanların yatırdığı, harcadığı ve kalan tutar
-- Sepette bekleyen (new) ve iptal edilen siparişler düşülmez.
WITH hareket AS (
    SELECT user_id, amount AS yatirilan, 0 AS harcanan
    FROM lunch_cashmove
    UNION ALL
    SELECT user_id, 0, price
    FROM lunch_order
    WHERE state IN ('ordered', 'sent', 'confirmed') AND active
)
SELECT r.name AS kullanici, SUM(h.yatirilan) AS yatirilan, SUM(h.harcanan) AS harcanan,
       SUM(h.yatirilan - h.harcanan) AS bakiye
FROM hareket h
JOIN res_users u ON u.id = h.user_id
JOIN res_partner r ON r.id = u.partner_id
GROUP BY u.id, r.name
ORDER BY bakiye, kullanici;
