-- eLearning: enrollment and completion by course
-- People who were invited but did not join are not counted as attendees. Attendees who left (active = false) are excluded.
-- Names are in Turkish (tr_TR) if available, otherwise in English; change the language code if needed.
SELECT COALESCE(k.name ->> 'tr_TR', k.name ->> 'en_US') AS course, k.total_slides AS content_count,
       SUM(CASE WHEN d.member_status = 'invited' THEN 1 ELSE 0 END)   AS invited,
       SUM(CASE WHEN d.member_status <> 'invited' THEN 1 ELSE 0 END)  AS attendees,
       SUM(CASE WHEN d.member_status = 'joined' THEN 1 ELSE 0 END)    AS not_started,
       SUM(CASE WHEN d.member_status = 'ongoing' THEN 1 ELSE 0 END)   AS ongoing,
       SUM(CASE WHEN d.member_status = 'completed' THEN 1 ELSE 0 END) AS completed,
       ROUND(AVG(CASE WHEN d.member_status <> 'invited' THEN d.completion END), 1) AS average_progress
FROM slide_channel k
JOIN slide_channel_partner d ON d.channel_id = k.id AND d.active
WHERE k.active
GROUP BY k.id, k.name, k.total_slides
ORDER BY attendees DESC, course;
