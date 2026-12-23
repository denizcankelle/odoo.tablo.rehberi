-- E-öğrenme: kurs bazında katılım ve bitirme durumu
-- Davet edilip katılmayanlar katılımcı sayısına girmez. Ayrılan katılımcılar (active = false) alınmaz.
SELECT COALESCE(k.name ->> 'tr_TR', k.name ->> 'en_US') AS kurs, k.total_slides AS icerik_sayisi,
       SUM(CASE WHEN d.member_status = 'invited' THEN 1 ELSE 0 END)   AS davetli,
       SUM(CASE WHEN d.member_status <> 'invited' THEN 1 ELSE 0 END)  AS katilimci,
       SUM(CASE WHEN d.member_status = 'joined' THEN 1 ELSE 0 END)    AS baslamayan,
       SUM(CASE WHEN d.member_status = 'ongoing' THEN 1 ELSE 0 END)   AS suren,
       SUM(CASE WHEN d.member_status = 'completed' THEN 1 ELSE 0 END) AS bitiren,
       ROUND(AVG(CASE WHEN d.member_status <> 'invited' THEN d.completion END), 1) AS ortalama_ilerleme
FROM slide_channel k
JOIN slide_channel_partner d ON d.channel_id = k.id AND d.active
WHERE k.active
GROUP BY k.id, k.name, k.total_slides
ORDER BY katilimci DESC, kurs;
