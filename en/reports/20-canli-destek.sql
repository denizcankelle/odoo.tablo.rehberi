-- Live chat: number of sessions, response time and satisfaction by agent
-- Times are converted to minutes. Satisfaction is the percentage of rated sessions where the visitor answered "satisfied" (5).
-- Change the time zone (Europe/Istanbul) if needed.
WITH p AS (
    SELECT DATE '2026-01-01' AS first_day, DATE '2026-12-31' AS last_day
)
SELECT r.name AS agent, COUNT(DISTINCT h.channel_id) AS sessions,
       ROUND(CAST(AVG(h.response_time_hour) * 60 AS numeric), 1)    AS avg_response_min,
       ROUND(CAST(AVG(h.session_duration_hour) * 60 AS numeric), 1) AS avg_duration_min,
       COUNT(h.rating) AS rated,
       ROUND(100.0 * SUM(CASE WHEN h.rating = '5' THEN 1 ELSE 0 END) / NULLIF(COUNT(h.rating), 0), 1) AS satisfaction_pct
FROM im_livechat_channel_member_history h
JOIN p ON CAST(h.create_date AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date) BETWEEN p.first_day AND p.last_day
JOIN res_partner r ON r.id = h.partner_id
WHERE h.livechat_member_type = 'agent'
GROUP BY r.id, r.name
ORDER BY sessions DESC, agent;
