-- Canlı destek: temsilci bazında görüşme sayısı, yanıt süresi ve memnuniyet
-- Süreler dakikaya çevrilir. Memnuniyet, puan verilen görüşmelerde "memnun" (5) diyenlerin yüzdesidir.
WITH p AS (
    SELECT DATE '2026-01-01' AS ilk_gun, DATE '2026-12-31' AS son_gun
)
SELECT r.name AS temsilci, COUNT(DISTINCT h.channel_id) AS gorusme,
       ROUND(CAST(AVG(h.response_time_hour) * 60 AS numeric), 1)    AS ort_yanit_dk,
       ROUND(CAST(AVG(h.session_duration_hour) * 60 AS numeric), 1) AS ort_sure_dk,
       COUNT(h.rating) AS puan_veren,
       ROUND(100.0 * SUM(CASE WHEN h.rating = '5' THEN 1 ELSE 0 END) / NULLIF(COUNT(h.rating), 0), 1) AS memnuniyet_yuzde
FROM im_livechat_channel_member_history h
JOIN p ON CAST(h.create_date AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date) BETWEEN p.ilk_gun AND p.son_gun
JOIN res_partner r ON r.id = h.partner_id
WHERE h.livechat_member_type = 'agent'
GROUP BY r.id, r.name
ORDER BY gorusme DESC, temsilci;
