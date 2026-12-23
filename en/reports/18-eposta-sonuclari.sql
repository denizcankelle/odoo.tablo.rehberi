-- Mass email results: delivered, opened, clicked and bounced
-- Test mailings are excluded. Rates are based on delivered emails.
-- Opens cannot be measured if the recipient's email program blocks images; the real number can be higher.
-- Change the time zone (Europe/Istanbul) if needed.
WITH p AS (
    SELECT DATE '2026-01-01' AS first_day, DATE '2026-12-31' AS last_day
), summary AS (
    SELECT t.mass_mailing_id,
           COUNT(*) AS recipients,
           SUM(CASE WHEN t.trace_status IN ('sent', 'open', 'reply') THEN 1 ELSE 0 END) AS delivered,
           SUM(CASE WHEN t.trace_status IN ('open', 'reply') THEN 1 ELSE 0 END)         AS opened,
           SUM(CASE WHEN t.links_click_datetime IS NOT NULL THEN 1 ELSE 0 END)          AS clicked,
           SUM(CASE WHEN t.trace_status = 'bounce' THEN 1 ELSE 0 END)                   AS bounced,
           SUM(CASE WHEN t.trace_status IN ('error', 'cancel') THEN 1 ELSE 0 END)       AS not_sent
    FROM mailing_trace t
    WHERE t.trace_type = 'mail' AND t.is_test_trace IS NOT TRUE
    GROUP BY t.mass_mailing_id
)
SELECT m.subject AS subject, CAST(m.sent_date AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date) AS sent_on,
       o.recipients, o.delivered, o.opened, o.clicked, o.bounced, o.not_sent,
       ROUND(100.0 * o.opened / NULLIF(o.delivered, 0), 1) AS open_rate,
       ROUND(100.0 * o.clicked / NULLIF(o.delivered, 0), 1) AS click_rate
FROM summary o
JOIN mailing_mailing m ON m.id = o.mass_mailing_id
JOIN p ON CAST(m.sent_date AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date) BETWEEN p.first_day AND p.last_day
ORDER BY sent_on DESC, subject;
