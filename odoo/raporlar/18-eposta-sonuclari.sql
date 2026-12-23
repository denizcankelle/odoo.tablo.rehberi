-- Toplu e-posta sonuçları: gönderilen, açılan, tıklanan ve geri dönen
-- Deneme gönderimleri alınmaz. Oranlar ulaşan e-postalara göredir.
-- Açılma, alıcının e-posta programı görselleri engelliyorsa ölçülemez; gerçek sayı daha yüksek olabilir.
WITH p AS (
    SELECT DATE '2026-01-01' AS ilk_gun, DATE '2026-12-31' AS son_gun
), ozet AS (
    SELECT t.mass_mailing_id,
           COUNT(*) AS alici,
           SUM(CASE WHEN t.trace_status IN ('sent', 'open', 'reply') THEN 1 ELSE 0 END) AS ulasan,
           SUM(CASE WHEN t.trace_status IN ('open', 'reply') THEN 1 ELSE 0 END)         AS acan,
           SUM(CASE WHEN t.links_click_datetime IS NOT NULL THEN 1 ELSE 0 END)          AS tiklayan,
           SUM(CASE WHEN t.trace_status = 'bounce' THEN 1 ELSE 0 END)                   AS geri_donen,
           SUM(CASE WHEN t.trace_status IN ('error', 'cancel') THEN 1 ELSE 0 END)       AS gonderilemeyen
    FROM mailing_trace t
    WHERE t.trace_type = 'mail' AND t.is_test_trace IS NOT TRUE
    GROUP BY t.mass_mailing_id
)
SELECT m.subject AS konu, CAST(m.sent_date AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date) AS gonderim,
       o.alici, o.ulasan, o.acan, o.tiklayan, o.geri_donen, o.gonderilemeyen,
       ROUND(100.0 * o.acan / NULLIF(o.ulasan, 0), 1) AS acilma_yuzde,
       ROUND(100.0 * o.tiklayan / NULLIF(o.ulasan, 0), 1) AS tiklama_yuzde
FROM ozet o
JOIN mailing_mailing m ON m.id = o.mass_mailing_id
JOIN p ON CAST(m.sent_date AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Istanbul' AS date) BETWEEN p.ilk_gun AND p.son_gun
ORDER BY gonderim DESC, konu;
